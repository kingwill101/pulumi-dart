// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicelinker_get_linker_dryrun_args_doc}
/// Arguments for getLinkerDryrun.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_get_linker_dryrun_args_doc}
class const GetLinkerDryrunArgs({
  /// The name of dryrun.
  required final pulumi.Input<String> dryrunName,

  /// The fully qualified Azure Resource manager identifier of the resource to be connected.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dryrunName': dryrunName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dryrunName: pulumi.decodeInput(map['dryrunName'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
