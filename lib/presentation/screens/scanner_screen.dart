import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/repositories/portal_repository.dart';
import '../blocs/scanner/scanner_bloc.dart';
import '../blocs/scanner/scanner_event.dart';
import '../blocs/scanner/scanner_state.dart';
import '../widgets/dossier_sheet.dart';
import '../widgets/resident_card.dart';

/// Обёртка: создаёт ScannerBloc для этого экрана
class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  static Route<void> route() {
    return MaterialPageRoute(builder: (_) => const ScannerScreen());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ScannerBloc(repository: context.read<PortalRepository>()),
      child: const _ScannerView(),
    );
  }
}

class _ScannerView extends StatefulWidget {
  const _ScannerView();

  @override
  State<_ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends State<_ScannerView> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounce;
  String? _status; // null = любой

  // Варианты фильтра: подпись -> значение для API
  static const List<(String, String?)> _statusOptions = [
    ('ВСЕ', null),
    ('ЖИВ', 'alive'),
    ('МЁРТВ', 'dead'),
    ('НЕИЗВЕСТНО', 'unknown'),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<ScannerBloc>().add(const ScannerLoadMoreEvent());
    }
  }

  void _search() {
    context.read<ScannerBloc>().add(
      ScannerSearchEvent(name: _controller.text, status: _status),
    );
  }

  /// Ждём 500 мс после последнего символа, чтобы не слать запрос на каждую букву
  void _onNameChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), _search);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ПОИСК ДВОЙНИКОВ',
          style: TextStyle(
            color: AppTheme.portalGreen,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchField(),
            const SizedBox(height: 12),
            _buildStatusFilters(),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<ScannerBloc, ScannerState>(
                builder: (context, state) => _buildContent(context, state),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _controller,
      onChanged: _onNameChanged,
      onSubmitted: (_) => _search(),
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Имя существа (например, Rick)',
        prefixIcon: const Icon(Icons.radar, color: AppTheme.portalGreen),
        filled: true,
        fillColor: AppTheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.portalGreen),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.portalGreen),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppTheme.portalGreen, width: 2),
        ),
      ),
    );
  }

  Widget _buildStatusFilters() {
    return Wrap(
      spacing: 8,
      children: _statusOptions.map((option) {
        final (label, value) = option;
        final isSelected = _status == value;
        return ChoiceChip(
          label: Text(label),
          selected: isSelected,
          showCheckmark: false,
          selectedColor: AppTheme.portalGreen,
          backgroundColor: AppTheme.surface,
          side: const BorderSide(color: AppTheme.portalGreen),
          labelStyle: TextStyle(
            color: isSelected ? AppTheme.background : AppTheme.portalGreen,
            fontWeight: FontWeight.bold,
          ),
          onSelected: (_) {
            setState(() => _status = value);
            _search();
          },
        );
      }).toList(),
    );
  }

  Widget _buildContent(BuildContext context, ScannerState state) {
    if (state is ScannerInitialState) {
      return const Center(
        child: Text(
          'Введите имя или выберите статус,\nчтобы найти двойников в мультивселенной.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 15),
        ),
      );
    }

    if (state is ScannerLoadingState) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.portalGreen),
      );
    }

    if (state is ScannerErrorState) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.dangerRed, fontSize: 15),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.dangerRed,
                foregroundColor: Colors.white,
              ),
              onPressed: _search,
              icon: const Icon(Icons.refresh),
              label: const Text('ПОВТОРИТЬ'),
            ),
          ],
        ),
      );
    }

    if (state is ScannerLoadedState) {
      if (state.characters.isEmpty) {
        return const Center(
          child: Text(
            'ДВОЙНИКОВ НЕ ОБНАРУЖЕНО\nПопробуйте изменить имя или статус.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 15),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'НАЙДЕНО ВЕРСИЙ В МУЛЬТИВСЕЛЕННОЙ: ${state.count}',
            style: const TextStyle(
              color: AppTheme.portalGreen,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              controller: _scrollController,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.78,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: state.characters.length,
              itemBuilder: (context, index) {
                final character = state.characters[index];
                return ResidentCard(
                  character: character,
                  onTap: () => DossierSheet.show(context, character),
                );
              },
            ),
          ),
          if (state.isLoadingMore)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: LinearProgressIndicator(color: AppTheme.portalGreen),
            ),
        ],
      );
    }

    return const SizedBox.shrink();
  }
}