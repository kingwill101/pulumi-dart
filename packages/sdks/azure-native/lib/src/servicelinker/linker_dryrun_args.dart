// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_or_update_dryrun_parameters.dart';

/// {@template pulumi_servicelinker_linker_dryrun_args_doc}
/// The set of arguments for LinkerDryrun.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_linker_dryrun_args_doc}
class const LinkerDryrunArgs({
  /// The name of dryrun.
  final pulumi.Input<String?>? dryrunName,

  /// The parameters of the dryrun
  final pulumi.Input<CreateOrUpdateDryrunParameters?>? parameters,

  /// The fully qualified Azure Resource manager identifier of the resource to be connected.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dryrunName': ?dryrunName,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            CreateOrUpdateDryrunParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dryrunName: pulumi.decodeOptionalInput(
        map['dryrunName'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        CreateOrUpdateDryrunParameters.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
