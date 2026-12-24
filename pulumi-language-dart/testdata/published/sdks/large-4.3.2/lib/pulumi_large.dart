// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_large/index.dart' as module_index;
import 'package:pulumi_large/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final MapArgs = module_index.MapArgs.new;
  final MapType = module_index.MapType.new;
  final StringArgs = module_index.StringArgs.new;
  final StringType = module_index.StringType.new;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Large = module_providers.ProviderProvider.new;
}
