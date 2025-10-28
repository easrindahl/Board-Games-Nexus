import 'package:provider/provider.dart';
import 'package:team4_group_project/viewmodels/home_viewmodel.dart';

/// Central place to declare app-level providers.
/// Mirrors the sample project's `providers/` pattern.
final appProviders = [
  ChangeNotifierProvider<HomeViewModel>(create: (_) => HomeViewModel()),
];
