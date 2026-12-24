// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_list_session_host_single_registration_tokens_args_doc}
/// Arguments for listSessionHostSingleRegistrationTokens.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_list_session_host_single_registration_tokens_args_doc}
class const ListSessionHostSingleRegistrationTokensArgs({
  /// Expiration time of the registration token in UTC.
  required final pulumi.Input<String> expirationTimeInUtc,

  /// The name of the host pool within the specified resource group
  required final pulumi.Input<String> hostPoolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the session host within the specified host pool
  required final pulumi.Input<String> sessionHostName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTimeInUtc': expirationTimeInUtc,
      'hostPoolName': hostPoolName,
      'resourceGroupName': resourceGroupName,
      'sessionHostName': sessionHostName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTimeInUtc: pulumi.decodeInput(
        map['expirationTimeInUtc'],
        pulumi.decodeString,
      ),
      hostPoolName: pulumi.decodeInput(
        map['hostPoolName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sessionHostName: pulumi.decodeInput(
        map['sessionHostName'],
        pulumi.decodeString,
      ),
    );
  }
}
