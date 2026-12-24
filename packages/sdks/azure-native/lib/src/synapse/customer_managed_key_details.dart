// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kek_identity_properties.dart';
import 'workspace_key_details.dart';

/// Details of the customer managed key associated with the workspace
class const CustomerManagedKeyDetails({
  /// Key encryption key
  final pulumi.Input<KekIdentityProperties?>? kekIdentity,

  /// The key object of the workspace
  final pulumi.Input<WorkspaceKeyDetails?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kekIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            KekIdentityProperties,
            Map<String, dynamic>
          >(kekIdentity, (value) => value.toMap()),
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceKeyDetails,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kekIdentity: pulumi.decodeOptionalObjectInput(
        map['kekIdentity'],
        KekIdentityProperties.fromMap,
      ),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        WorkspaceKeyDetails.fromMap,
      ),
    );
  }
}
