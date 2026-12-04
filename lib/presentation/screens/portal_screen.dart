import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_theme.dart';
import '../blocs/portal/portal_bloc.dart';
import '../blocs/portal/portal_event.dart';
import '../blocs/portal/portal_state.dart';
import '../widgets/portal_vortex.dart';
import '../widgets/resident_card.dart';

class PortalScreen extends StatelessWidget {
  const PortalScreen({super.key});

  void _shootPortal(BuildContext context) {
    HapticFeedback.heavyImpact();
    context.read<PortalBloc>().add(const OpenRandomPortalEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PORTAL GUN // C-137',
          style: TextStyle(
            color: AppTheme.portalGreen,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: BlocBuilder<PortalBloc, PortalState>(
        builder: (context, state) {
          final isOpening = state is PortalOpeningState;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // 1. Табло координат измерения
                _buildCoordinatesBoard(state),
                const SizedBox(height: 24),

                // 2. Воронка портала
                PortalVortex(
                  isOpening: isOpening,
                  onTap: () => _shootPortal(context),
                ),
                const SizedBox(height: 24),

                // 3. Зона радара (жители или подсказка)
                Expanded(
                  child: _buildRadarSection(context, state),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCoordinatesBoard(PortalState state) {
    String dimensionText = 'ГОТОВ К ПРЫЖКУ';
    String locationTitle = 'Нажмите на портал, чтобы выбрать координаты';

    if (state is PortalOpeningState) {
      dimensionText = 'КАЛИБРОВКА...';
      locationTitle = 'Поиск стабильного разрыва пространства...';
    } else if (state is PortalOpenedState) {
      dimensionText = 'LOC #${state.location.id} • ${state.location.dimension}';
      locationTitle = '${state.location.name} (${state.location.type})';
    } else if (state is PortalErrorState) {
      dimensionText = 'ОШИБКА СВЯЗИ';
      locationTitle = state.message;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: state is PortalErrorState
              ? AppTheme.dangerRed
              : AppTheme.portalGreen,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dimensionText.toUpperCase(),
            style: TextStyle(
              color: state is PortalErrorState
                  ? AppTheme.dangerRed
                  : AppTheme.portalGreen,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            locationTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildRadarSection(BuildContext context, PortalState state) {
    if (state is PortalInitialState) {
      return const Center(
        child: Text(
          'Заряд портальной жидкости: 100%\nОжидание запуска...',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppTheme.textSecondary, fontSize: 15),
        ),
      );
    }

    if (state is PortalOpeningState) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.portalGreen),
      );
    }

    if (state is PortalErrorState) {
      return Center(
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.dangerRed,
            foregroundColor: Colors.white,
          ),
          onPressed: () => _shootPortal(context),
          icon: const Icon(Icons.refresh),
          label: const Text('ПОВТОРИТЬ ПРЫЖОК'),
        ),
      );
    }

    if (state is PortalOpenedState) {
      if (state.residents.isEmpty) {
        return const Center(
          child: Text(
            'РАДАР ПУСТ\nВ этом измерении не обнаружено живых существ.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 15),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ОБНАРУЖЕНО СУЩЕСТВ: ${state.residents.length}',
            style: const TextStyle(
              color: AppTheme.portalGreen,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.78,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: state.residents.length,
              itemBuilder: (context, index) {
                final resident = state.residents[index];
                return ResidentCard(
                  character: resident,
                  onTap: () {
                    // В Спринте 4 здесь откроется шторка Досье с эпизодами!
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Сканирование: ${resident.name}...'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }
}
