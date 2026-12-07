import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/character.dart';
import '../../domain/entities/episode.dart';
import '../../domain/repositories/portal_repository.dart';
import '../blocs/dossier/dossier_bloc.dart';
import '../blocs/dossier/dossier_event.dart';
import '../blocs/dossier/dossier_state.dart';

class DossierSheet extends StatefulWidget {
  final Character character;

  const DossierSheet({super.key, required this.character});

  /// Открыть шторку с досье персонажа
  static Future<void> show(BuildContext context, Character character) {
    final repository = context.read<PortalRepository>();

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider(
        create: (_) => DossierBloc(repository: repository)
          ..add(LoadDossierEpisodesEvent(character.episodeIds)),
        child: DossierSheet(character: character),
      ),
    );
  }

  @override
  State<DossierSheet> createState() => _DossierSheetState();
}

class _DossierSheetState extends State<DossierSheet> {
  Episode? _selectedEpisode;

  @override
  Widget build(BuildContext context) {
    final character = widget.character;
    final statusColor = AppTheme.statusColor(character.status);

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        color: AppTheme.background.withValues(alpha: 0.96),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 48,
                height: 4,
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildAvatar(character, statusColor),
            const SizedBox(height: 16),
            Text(
              character.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _terminalLine('SPECIES', character.species),
            _terminalLine('GENDER', character.gender),
            _terminalLine('ORIGIN', character.originName),
            _terminalLine('LAST SEEN', character.locationName),
            const SizedBox(height: 20),
            Text(
              'ХРОНОЛОГИЯ ПОЯВЛЕНИЙ (${character.episodeIds.length})',
              style: const TextStyle(
                color: AppTheme.portalGreen,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 10),
            _buildEpisodesSection(character),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(Character character, Color statusColor) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          CachedNetworkImage(
            imageUrl: character.image,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (_, __) => const SizedBox(
              height: 220,
              child: Center(
                child: CircularProgressIndicator(color: AppTheme.portalGreen),
              ),
            ),
            errorWidget: (_, __, ___) => const SizedBox(
              height: 220,
              child: Center(child: Icon(Icons.person, size: 60)),
            ),
          ),
          // Штамп статуса в углу
          Positioned(
            top: 14,
            right: 14,
            child: Transform.rotate(
              angle: 0.2,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: statusColor, width: 2),
                ),
                child: Text(
                  character.status.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Строка в стиле терминала: > KEY: value
  Widget _terminalLine(String key, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '> $key: ',
              style: const TextStyle(
                color: AppTheme.portalGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(text: value),
          ],
        ),
        style: const TextStyle(fontSize: 14),
      ),
    );
  }

  Widget _buildEpisodesSection(Character character) {
    return BlocBuilder<DossierBloc, DossierState>(
      builder: (context, state) {
        if (state is DossierLoadingState || state is DossierInitialState) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: CircularProgressIndicator(color: AppTheme.portalGreen),
            ),
          );
        }

        if (state is DossierErrorState) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                state.message,
                style: const TextStyle(color: AppTheme.dangerRed),
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.dangerRed,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => context
                    .read<DossierBloc>()
                    .add(LoadDossierEpisodesEvent(character.episodeIds)),
                icon: const Icon(Icons.refresh),
                label: const Text('ПОВТОРИТЬ'),
              ),
            ],
          );
        }

        if (state is DossierLoadedState) {
          if (state.episodes.isEmpty) {
            return const Text(
              'Появлений не зафиксировано.',
              style: TextStyle(color: AppTheme.textSecondary),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.episodes.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final episode = state.episodes[index];
                    return _buildEpisodeCapsule(episode);
                  },
                ),
              ),
              if (_selectedEpisode != null) ...[
                const SizedBox(height: 12),
                _buildEpisodeInfo(_selectedEpisode!),
              ],
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildEpisodeCapsule(Episode episode) {
    final isSelected = _selectedEpisode == episode;

    return GestureDetector(
      onTap: () => setState(() => _selectedEpisode = episode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.portalGreen : AppTheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.portalGreen),
        ),
        child: Text(
          episode.episodeCode,
          style: TextStyle(
            color: isSelected ? AppTheme.background : AppTheme.portalGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildEpisodeInfo(Episode episode) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.portalGreen.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${episode.episodeCode} • ${episode.name}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Text(
            'Дата выхода: ${episode.airDate}',
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}