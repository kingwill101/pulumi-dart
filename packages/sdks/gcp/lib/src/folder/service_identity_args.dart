// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_folder_service_identity_service_identity_args_doc}
/// The set of arguments for ServiceIdentity.
/// {@endtemplate}
/// {@macro pulumi_folder_service_identity_service_identity_args_doc}
class const ServiceIdentityArgs({
  /// The folder in which the resource belongs.
  required final pulumi.Input<String> folder,

  /// The service to generate identity for.
  ///
  /// - - -
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'folder': folder, 'service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
