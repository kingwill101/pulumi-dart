// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Document processor properties
class const DocumentProcessorPropertiesResponse({
  /// The managed resource provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The ID (GUID) of an SharePoint Online (SPO) tenant associated with this document processor resource
  required final pulumi.Input<String> spoTenantId,

  /// The URL of an SharePoint Online (SPO) tenant associated with this document processor resource
  required final pulumi.Input<String> spoTenantUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'spoTenantId': spoTenantId,
      'spoTenantUrl': spoTenantUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      spoTenantId: pulumi.decodeInput(map['spoTenantId'], pulumi.decodeString),
      spoTenantUrl: pulumi.decodeInput(
        map['spoTenantUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
