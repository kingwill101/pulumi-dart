// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_policies_recipe_install_step_archive_extraction.dart';
import 'guest_policies_recipe_install_step_dpkg_installation.dart';
import 'guest_policies_recipe_install_step_file_copy.dart';
import 'guest_policies_recipe_install_step_file_exec.dart';
import 'guest_policies_recipe_install_step_msi_installation.dart';
import 'guest_policies_recipe_install_step_rpm_installation.dart';
import 'guest_policies_recipe_install_step_script_run.dart';

class const GuestPoliciesRecipeInstallStep({
  /// Extracts an archive into the specified directory.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeInstallStepArchiveExtraction?>?
  archiveExtraction,

  /// Installs a deb file via dpkg.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeInstallStepDpkgInstallation?>?
  dpkgInstallation,

  /// Copies a file onto the instance.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeInstallStepFileCopy?>? fileCopy,

  /// Executes an artifact or local file.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeInstallStepFileExec?>? fileExec,

  /// Installs an MSI file.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeInstallStepMsiInstallation?>?
  msiInstallation,

  /// Installs an rpm file via the rpm utility.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeInstallStepRpmInstallation?>?
  rpmInstallation,

  /// Runs commands in a shell.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeInstallStepScriptRun?>? scriptRun,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveExtraction':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeInstallStepArchiveExtraction,
            Map<String, dynamic>
          >(archiveExtraction, (value) => value.toMap()),
      'dpkgInstallation':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeInstallStepDpkgInstallation,
            Map<String, dynamic>
          >(dpkgInstallation, (value) => value.toMap()),
      'fileCopy':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeInstallStepFileCopy,
            Map<String, dynamic>
          >(fileCopy, (value) => value.toMap()),
      'fileExec':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeInstallStepFileExec,
            Map<String, dynamic>
          >(fileExec, (value) => value.toMap()),
      'msiInstallation':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeInstallStepMsiInstallation,
            Map<String, dynamic>
          >(msiInstallation, (value) => value.toMap()),
      'rpmInstallation':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeInstallStepRpmInstallation,
            Map<String, dynamic>
          >(rpmInstallation, (value) => value.toMap()),
      'scriptRun':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeInstallStepScriptRun,
            Map<String, dynamic>
          >(scriptRun, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveExtraction: pulumi.decodeOptionalObjectInput(
        map['archiveExtraction'],
        GuestPoliciesRecipeInstallStepArchiveExtraction.fromMap,
      ),
      dpkgInstallation: pulumi.decodeOptionalObjectInput(
        map['dpkgInstallation'],
        GuestPoliciesRecipeInstallStepDpkgInstallation.fromMap,
      ),
      fileCopy: pulumi.decodeOptionalObjectInput(
        map['fileCopy'],
        GuestPoliciesRecipeInstallStepFileCopy.fromMap,
      ),
      fileExec: pulumi.decodeOptionalObjectInput(
        map['fileExec'],
        GuestPoliciesRecipeInstallStepFileExec.fromMap,
      ),
      msiInstallation: pulumi.decodeOptionalObjectInput(
        map['msiInstallation'],
        GuestPoliciesRecipeInstallStepMsiInstallation.fromMap,
      ),
      rpmInstallation: pulumi.decodeOptionalObjectInput(
        map['rpmInstallation'],
        GuestPoliciesRecipeInstallStepRpmInstallation.fromMap,
      ),
      scriptRun: pulumi.decodeOptionalObjectInput(
        map['scriptRun'],
        GuestPoliciesRecipeInstallStepScriptRun.fromMap,
      ),
    );
  }
}
