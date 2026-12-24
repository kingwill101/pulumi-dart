// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'software_recipe_step_copy_file_response.dart';
import 'software_recipe_step_exec_file_response.dart';
import 'software_recipe_step_extract_archive_response.dart';
import 'software_recipe_step_install_dpkg_response.dart';
import 'software_recipe_step_install_msi_response.dart';
import 'software_recipe_step_install_rpm_response.dart';
import 'software_recipe_step_run_script_response.dart';

/// An action that can be taken as part of installing or updating a recipe.
class const SoftwareRecipeStepResponse({
  /// Extracts an archive into the specified directory.
  required final pulumi.Input<SoftwareRecipeStepExtractArchiveResponse>
  archiveExtraction,

  /// Installs a deb file via dpkg.
  required final pulumi.Input<SoftwareRecipeStepInstallDpkgResponse>
  dpkgInstallation,

  /// Copies a file onto the instance.
  required final pulumi.Input<SoftwareRecipeStepCopyFileResponse> fileCopy,

  /// Executes an artifact or local file.
  required final pulumi.Input<SoftwareRecipeStepExecFileResponse> fileExec,

  /// Installs an MSI file.
  required final pulumi.Input<SoftwareRecipeStepInstallMsiResponse>
  msiInstallation,

  /// Installs an rpm file via the rpm utility.
  required final pulumi.Input<SoftwareRecipeStepInstallRpmResponse>
  rpmInstallation,

  /// Runs commands in a shell.
  required final pulumi.Input<SoftwareRecipeStepRunScriptResponse> scriptRun,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveExtraction':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepExtractArchiveResponse,
            Map<String, dynamic>
          >(archiveExtraction, (value) => value.toMap()),
      'dpkgInstallation':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepInstallDpkgResponse,
            Map<String, dynamic>
          >(dpkgInstallation, (value) => value.toMap()),
      'fileCopy':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepCopyFileResponse,
            Map<String, dynamic>
          >(fileCopy, (value) => value.toMap()),
      'fileExec':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepExecFileResponse,
            Map<String, dynamic>
          >(fileExec, (value) => value.toMap()),
      'msiInstallation':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepInstallMsiResponse,
            Map<String, dynamic>
          >(msiInstallation, (value) => value.toMap()),
      'rpmInstallation':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepInstallRpmResponse,
            Map<String, dynamic>
          >(rpmInstallation, (value) => value.toMap()),
      'scriptRun':
          pulumi.Input.mapInputValue<
            SoftwareRecipeStepRunScriptResponse,
            Map<String, dynamic>
          >(scriptRun, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveExtraction: pulumi.decodeObjectInput(
        map['archiveExtraction'],
        SoftwareRecipeStepExtractArchiveResponse.fromMap,
      ),
      dpkgInstallation: pulumi.decodeObjectInput(
        map['dpkgInstallation'],
        SoftwareRecipeStepInstallDpkgResponse.fromMap,
      ),
      fileCopy: pulumi.decodeObjectInput(
        map['fileCopy'],
        SoftwareRecipeStepCopyFileResponse.fromMap,
      ),
      fileExec: pulumi.decodeObjectInput(
        map['fileExec'],
        SoftwareRecipeStepExecFileResponse.fromMap,
      ),
      msiInstallation: pulumi.decodeObjectInput(
        map['msiInstallation'],
        SoftwareRecipeStepInstallMsiResponse.fromMap,
      ),
      rpmInstallation: pulumi.decodeObjectInput(
        map['rpmInstallation'],
        SoftwareRecipeStepInstallRpmResponse.fromMap,
      ),
      scriptRun: pulumi.decodeObjectInput(
        map['scriptRun'],
        SoftwareRecipeStepRunScriptResponse.fromMap,
      ),
    );
  }
}
