// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_docs/index.dart' as module_index;
import 'package:pulumi_docs/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final FunArgs = module_index.FunArgs.new;
  final FunResult = module_index.FunResult.new;
  final FunResultArgs = module_index.FunResult.new;
  final MultiWordArgs = module_index.MultiWordArgs.new;
  final MultiWordResult = module_index.MultiWordResult.new;
  final MultiWordResultArgs = module_index.MultiWordResult.new;
  final ResourceArgs = module_index.ResourceArgs.new;
  final ResourceData = module_index.ResourceData.new;
  final ResourceDataArgs = module_index.ResourceData.new;
  final ResourceType = module_index.ResourceType.new;
  final fun = module_index.fun;
  final funOutput = module_index.funOutput;
  final multiWord = module_index.multiWord;
  final multiWordOutput = module_index.multiWordOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Docs = module_providers.ProviderProvider.new;
  final DocsArgs = module_providers.ProviderArgs.new;
  final ProviderArgs = module_providers.ProviderArgs.new;
}
