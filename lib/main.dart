import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/rick_morty_remote_ds.dart';
import 'data/repositories/portal_repository_impl.dart';
import 'domain/repositories/portal_repository.dart';
import 'presentation/blocs/portal/portal_bloc.dart';
import 'presentation/screens/portal_screen.dart';

void main() {
  final PortalRepository portalRepository = PortalRepositoryImpl(
    remoteDataSource: RickMortyRemoteDataSource(),
  );

  runApp(RickAndMortyPortalApp(portalRepository: portalRepository));
}

class RickAndMortyPortalApp extends StatelessWidget {
  final PortalRepository portalRepository;

  const RickAndMortyPortalApp({
    super.key,
    required this.portalRepository,
  });

  @override
  Widget build(BuildContext context) {
    // RepositoryProvider даёт репозиторий всему приложению (в т.ч. шторке досье)
    return RepositoryProvider<PortalRepository>.value(
      value: portalRepository,
      child: BlocProvider(
        create: (_) => PortalBloc(repository: portalRepository),
        child: MaterialApp(
          title: 'Portal Gun Explorer',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          home: const PortalScreen(),
        ),
      ),
    );
  }
}