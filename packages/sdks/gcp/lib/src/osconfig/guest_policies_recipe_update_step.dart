// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_policies_recipe_update_step_archive_extraction.dart';
import 'guest_policies_recipe_update_step_dpkg_installation.dart';
import 'guest_policies_recipe_update_step_file_copy.dart';
import 'guest_policies_recipe_update_step_file_exec.dart';
import 'guest_policies_recipe_update_step_msi_installation.dart';
import 'guest_policies_recipe_update_step_rpm_installation.dart';
import 'guest_policies_recipe_update_step_script_run.dart';

class const GuestPoliciesRecipeUpdateStep({
  /// Extracts an archive into the specified directory.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeUpdateStepArchiveExtraction?>?
  archiveExtraction,

  /// Installs a deb file via dpkg.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeUpdateStepDpkgInstallation?>?
  dpkgInstallation,

  /// Copies a file onto the instance.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeUpdateStepFileCopy?>? fileCopy,

  /// Executes an artifact or local file.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeUpdateStepFileExec?>? fileExec,

  /// Installs an MSI file.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeUpdateStepMsiInstallation?>?
  msiInstallation,

  /// Installs an rpm file via the rpm utility.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeUpdateStepRpmInstallation?>?
  rpmInstallation,

  /// Runs commands in a shell.
  /// Structure is documented below.
  final pulumi.Input<GuestPoliciesRecipeUpdateStepScriptRun?>? scriptRun,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveExtraction':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeUpdateStepArchiveExtraction,
            Map<String, dynamic>
          >(archiveExtraction, (value) => value.toMap()),
      'dpkgInstallation':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeUpdateStepDpkgInstallation,
            Map<String, dynamic>
          >(dpkgInstallation, (value) => value.toMap()),
      'fileCopy':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeUpdateStepFileCopy,
            Map<String, dynamic>
          >(fileCopy, (value) => value.toMap()),
      'fileExec':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeUpdateStepFileExec,
            Map<String, dynamic>
          >(fileExec, (value) => value.toMap()),
      'msiInstallation':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeUpdateStepMsiInstallation,
            Map<String, dynamic>
          >(msiInstallation, (value) => value.toMap()),
      'rpmInstallation':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeUpdateStepRpmInstallation,
            Map<String, dynamic>
          >(rpmInstallation, (value) => value.toMap()),
      'scriptRun':
          ?pulumi.Input.mapOptionalInputValue<
            GuestPoliciesRecipeUpdateStepScriptRun,
            Map<String, dynamic>
          >(scriptRun, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveExtraction: pulumi.decodeOptionalObjectInput(
        map['archiveExtraction'],
        GuestPoliciesRecipeUpdateStepArchiveExtraction.fromMap,
      ),
      dpkgInstallation: pulumi.decodeOptionalObjectInput(
        map['dpkgInstallation'],
        GuestPoliciesRecipeUpdateStepDpkgInstallation.fromMap,
      ),
      fileCopy: pulumi.decodeOptionalObjectInput(
        map['fileCopy'],
        GuestPoliciesRecipeUpdateStepFileCopy.fromMap,
      ),
      fileExec: pulumi.decodeOptionalObjectInput(
        map['fileExec'],
        GuestPoliciesRecipeUpdateStepFileExec.fromMap,
      ),
      msiInstallation: pulumi.decodeOptionalObjectInput(
        map['msiInstallation'],
        GuestPoliciesRecipeUpdateStepMsiInstallation.fromMap,
      ),
      rpmInstallation: pulumi.decodeOptionalObjectInput(
        map['rpmInstallation'],
        GuestPoliciesRecipeUpdateStepRpmInstallation.fromMap,
      ),
      scriptRun: pulumi.decodeOptionalObjectInput(
        map['scriptRun'],
        GuestPoliciesRecipeUpdateStepScriptRun.fromMap,
      ),
    );
  }
}
