// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kek_identity_properties_response.dart';
import 'workspace_key_details_response.dart';

/// Details of the customer managed key associated with the workspace
class const CustomerManagedKeyDetailsResponse({
  /// Key encryption key
  final pulumi.Input<KekIdentityPropertiesResponse?>? kekIdentity,

  /// The key object of the workspace
  final pulumi.Input<WorkspaceKeyDetailsResponse?>? key,

  /// The customer managed key status on the workspace
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kekIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            KekIdentityPropertiesResponse,
            Map<String, dynamic>
          >(kekIdentity, (value) => value.toMap()),
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceKeyDetailsResponse,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kekIdentity: pulumi.decodeOptionalObjectInput(
        map['kekIdentity'],
        KekIdentityPropertiesResponse.fromMap,
      ),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        WorkspaceKeyDetailsResponse.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
