// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryExternalConnections({
  /// The name of the external connection associated with a repository.
  required final pulumi.Input<String> externalConnectionName,
  final pulumi.Input<String?>? packageFormat,
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalConnectionName': externalConnectionName,
      'packageFormat': ?packageFormat,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalConnectionName: pulumi.decodeInput(
        map['externalConnectionName'],
        pulumi.decodeString,
      ),
      packageFormat: pulumi.decodeOptionalInput(
        map['packageFormat'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
