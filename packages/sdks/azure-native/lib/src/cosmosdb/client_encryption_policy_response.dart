// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_encryption_included_path_response.dart';

/// Cosmos DB client encryption policy.
class const ClientEncryptionPolicyResponse({
  /// Paths of the item that need encryption along with path-specific settings.
  required final pulumi.Input<List<ClientEncryptionIncludedPathResponse>>
  includedPaths,

  /// Version of the client encryption policy definition. Supported versions are 1 and 2. Version 2 supports id and partition key path encryption.
  required final pulumi.Input<int> policyFormatVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedPaths':
          pulumi.Input.mapInputValue<
            List<ClientEncryptionIncludedPathResponse>,
            List<Map<String, dynamic>>
          >(
            includedPaths,
            (value) =>
                pulumi.Input.encodeList<
                  ClientEncryptionIncludedPathResponse,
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
          ClientEncryptionIncludedPathResponse.fromMap,
        ),
      ),
      policyFormatVersion: pulumi.decodeInput(
        map['policyFormatVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}
