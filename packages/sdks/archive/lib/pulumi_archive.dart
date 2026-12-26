// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_archive/index.dart' as module_index;
import 'package:pulumi_archive/providers.dart' as module_providers;

final index = _IndexModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _IndexModuleNamespace {
  _IndexModuleNamespace();
  final File = module_index.File.new;
  final FileArgs = module_index.FileArgs.new;
  final FileSource = module_index.FileSource.new;
  final FileSourceArgs = module_index.FileSource.new;
  final FileState = module_index.FileState.new;
  final FileStateArgs = module_index.FileState.new;
  final GetFileArgs = module_index.GetFileArgs.new;
  final GetFileResult = module_index.GetFileResult.new;
  final GetFileResultArgs = module_index.GetFileResult.new;
  final GetFileSource = module_index.GetFileSource.new;
  final GetFileSourceArgs = module_index.GetFileSource.new;
  final getFile = module_index.getFile;
  final getFileOutput = module_index.getFileOutput;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Archive = module_providers.ProviderProvider.new;
  final ProviderTerraformConfigResult =
      module_providers.ProviderTerraformConfigResult.new;
  final ProviderTerraformConfigResultArgs =
      module_providers.ProviderTerraformConfigResult.new;
  final TerraformConfigArgs = module_providers.TerraformConfigArgs.new;
  final TerraformConfigResult = module_providers.TerraformConfigResult.new;
  final TerraformConfigResultArgs = module_providers.TerraformConfigResult.new;
  final terraformConfig = module_providers.terraformConfig;
  final terraformConfigOutput = module_providers.terraformConfigOutput;
}
