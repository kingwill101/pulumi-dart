// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_component/index.dart' as module_index;
import 'package:pulumi_component/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final ComponentCallable = module_index.ComponentCallable.new;
  final ComponentCallableArgs = module_index.ComponentCallableArgs.new;
  final ComponentCallableEchoMapArgs =
      module_index.ComponentCallableEchoMapArgs.new;
  final ComponentCallableEchoMapResult =
      module_index.ComponentCallableEchoMapResult.new;
  final ComponentCallableEchoMapResultArgs =
      module_index.ComponentCallableEchoMapResult.new;
  final ComponentCallableIdentityResult =
      module_index.ComponentCallableIdentityResult.new;
  final ComponentCallableIdentityResultArgs =
      module_index.ComponentCallableIdentityResult.new;
  final ComponentCallablePrefixedArgs =
      module_index.ComponentCallablePrefixedArgs.new;
  final ComponentCallablePrefixedResult =
      module_index.ComponentCallablePrefixedResult.new;
  final ComponentCallablePrefixedResultArgs =
      module_index.ComponentCallablePrefixedResult.new;
  final ComponentCustomRefInputOutput =
      module_index.ComponentCustomRefInputOutput.new;
  final ComponentCustomRefInputOutputArgs =
      module_index.ComponentCustomRefInputOutputArgs.new;
  final ComponentCustomRefOutput = module_index.ComponentCustomRefOutput.new;
  final ComponentCustomRefOutputArgs =
      module_index.ComponentCustomRefOutputArgs.new;
  final ComponentForeignChild = module_index.ComponentForeignChild.new;
  final ComponentForeignChildArgs = module_index.ComponentForeignChildArgs.new;
  final Custom = module_index.Custom.new;
  final CustomArgs = module_index.CustomArgs.new;
  final EchoMapArgs = module_index.EchoMapArgs.new;
  final EchoMapResult = module_index.EchoMapResult.new;
  final EchoMapResultArgs = module_index.EchoMapResult.new;
  final IdentityArgs = module_index.IdentityArgs.new;
  final IdentityResult = module_index.IdentityInvokeResult.new;
  final IdentityResultArgs = module_index.IdentityInvokeResult.new;
  final PrefixedArgs = module_index.PrefixedArgs.new;
  final PrefixedResult = module_index.PrefixedResult.new;
  final PrefixedResultArgs = module_index.PrefixedResult.new;
  final echoMap = module_index.echoMap;
  final echoMapOutput = module_index.echoMapOutput;
  final identity = module_index.identity;
  final identityOutput = module_index.identityOutput;
  final prefixed = module_index.prefixed;
  final prefixedOutput = module_index.prefixedOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Component = module_providers.ProviderProvider.new;
}
