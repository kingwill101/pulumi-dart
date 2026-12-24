// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_fail_on_create/index.dart' as module_index;
import 'package:pulumi_fail_on_create/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final FailArgs = module_index.FailArgs.new;
  final FailResult = module_index.FailResult.new;
  final FailResultArgs = module_index.FailResult.new;
  final ResourceArgs = module_index.ResourceArgs.new;
  final ResourceType = module_index.ResourceType.new;
  final fail = module_index.fail;
  final failOutput = module_index.failOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final FailOnCreate = module_providers.ProviderProvider.new;
}
