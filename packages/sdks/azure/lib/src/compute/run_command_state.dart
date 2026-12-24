// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_command_error_blob_managed_identity.dart';
import 'run_command_instance_view.dart';
import 'run_command_output_blob_managed_identity.dart';
import 'run_command_parameter.dart';
import 'run_command_protected_parameter.dart';
import 'run_command_source.dart';

/// Input properties used for looking up and filtering RunCommand resources.
class const RunCommandState({
  /// An `errorBlobManagedIdentity` block as defined below. User-assigned managed Identity that has access to errorBlobUri storage blob.
  final pulumi.Input<RunCommandErrorBlobManagedIdentity?>?
  errorBlobManagedIdentity,

  /// Specifies the Azure storage blob where script error stream will be uploaded.
  final pulumi.Input<String?>? errorBlobUri,
  final pulumi.Input<List<RunCommandInstanceView>?>? instanceViews,

  /// The Azure Region where the Virtual Machine Run Command should exist. Changing this forces a new Virtual Machine Run Command to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Virtual Machine Run Command. Changing this forces a new Virtual Machine Run Command to be created.
  final pulumi.Input<String?>? name,

  /// An `outputBlobManagedIdentity` block as defined below. User-assigned managed Identity that has access to outputBlobUri storage blob.
  final pulumi.Input<RunCommandOutputBlobManagedIdentity?>?
  outputBlobManagedIdentity,

  /// Specifies the Azure storage blob where script output stream will be uploaded. It can be basic blob URI with SAS token.
  final pulumi.Input<String?>? outputBlobUri,

  /// A list of `parameter` blocks as defined below. The parameters used by the script.
  final pulumi.Input<List<RunCommandParameter>?>? parameters,

  /// A list of `protectedParameter` blocks as defined below. The protected parameters used by the script.
  final pulumi.Input<List<RunCommandProtectedParameter>?>? protectedParameters,

  /// Specifies the user account password on the VM when executing the Virtual Machine Run Command.
  final pulumi.Input<String?>? runAsPassword,

  /// Specifies the user account on the VM when executing the Virtual Machine Run Command.
  final pulumi.Input<String?>? runAsUser,

  /// A `source` block as defined below. The source of the run command script.
  final pulumi.Input<RunCommandSource?>? source,

  /// A mapping of tags which should be assigned to the Virtual Machine Run Command.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Virtual Machine ID within which this Virtual Machine Run Command should exist. Changing this forces a new Virtual Machine Run Command to be created.
  final pulumi.Input<String?>? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorBlobManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            RunCommandErrorBlobManagedIdentity,
            Map<String, dynamic>
          >(errorBlobManagedIdentity, (value) => value.toMap()),
      'errorBlobUri': ?errorBlobUri,
      'instanceViews':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunCommandInstanceView>,
            List<Map<String, dynamic>>
          >(
            instanceViews,
            (value) =>
                pulumi.Input.encodeList<
                  RunCommandInstanceView,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'outputBlobManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            RunCommandOutputBlobManagedIdentity,
            Map<String, dynamic>
          >(outputBlobManagedIdentity, (value) => value.toMap()),
      'outputBlobUri': ?outputBlobUri,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunCommandParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  RunCommandParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectedParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunCommandProtectedParameter>,
            List<Map<String, dynamic>>
          >(
            protectedParameters,
            (value) =>
                pulumi.Input.encodeList<
                  RunCommandProtectedParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runAsPassword': ?runAsPassword,
      'runAsUser': ?runAsUser,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            RunCommandSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorBlobManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['errorBlobManagedIdentity'],
        RunCommandErrorBlobManagedIdentity.fromMap,
      ),
      errorBlobUri: pulumi.decodeOptionalInput(
        map['errorBlobUri'],
        pulumi.decodeString,
      ),
      instanceViews: pulumi.decodeOptionalInput(
        map['instanceViews'],
        (value) =>
            pulumi.decodeObjectList(value, RunCommandInstanceView.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputBlobManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['outputBlobManagedIdentity'],
        RunCommandOutputBlobManagedIdentity.fromMap,
      ),
      outputBlobUri: pulumi.decodeOptionalInput(
        map['outputBlobUri'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, RunCommandParameter.fromMap),
      ),
      protectedParameters: pulumi.decodeOptionalInput(
        map['protectedParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RunCommandProtectedParameter.fromMap,
        ),
      ),
      runAsPassword: pulumi.decodeOptionalInput(
        map['runAsPassword'],
        pulumi.decodeString,
      ),
      runAsUser: pulumi.decodeOptionalInput(
        map['runAsUser'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        RunCommandSource.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
