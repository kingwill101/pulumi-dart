// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiManagementServiceDomainOwnershipIdentifier.
class const GetApiManagementServiceDomainOwnershipIdentifierResult({
  /// The domain ownership identifier value.
  final String? domainOwnershipIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainOwnershipIdentifier': ?domainOwnershipIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainOwnershipIdentifier: pulumi.decodeOptional(
        map['domainOwnershipIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
