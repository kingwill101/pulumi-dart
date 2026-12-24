// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_encryption_included_path.dart';

/// Cosmos DB client encryption policy.
class const ClientEncryptionPolicy({
  /// Paths of the item that need encryption along with path-specific settings.
  required final pulumi.Input<List<ClientEncryptionIncludedPath>> includedPaths,

  /// Version of the client encryption policy definition. Supported versions are 1 and 2. Version 2 supports id and partition key path encryption.
  required final pulumi.Input<int> policyFormatVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedPaths':
          pulumi.Input.mapInputValue<
            List<ClientEncryptionIncludedPath>,
            List<Map<String, dynamic>>
          >(
            includedPaths,
            (value) =>
                pulumi.Input.encodeList<
                  ClientEncryptionIncludedPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyFormatVersion': policyFormatVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedPaths: pulumi.decodeInput(
        map['includedPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          ClientEncryptionIncludedPath.fromMap,
        ),
      ),
      policyFormatVersion: pulumi.decodeInput(
        map['policyFormatVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
