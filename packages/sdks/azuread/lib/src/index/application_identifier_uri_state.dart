// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationIdentifierUri resources.
class const ApplicationIdentifierUriState({
  /// The resource ID of the application registration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationId,

  /// The user-defined URI that uniquely identifies an application within its Azure AD tenant, or within a verified custom domain if the application is multi-tenant. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? identifierUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'identifierUri': ?identifierUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      identifierUri: pulumi.decodeOptionalInput(
        map['identifierUri'],
        pulumi.decodeString,
      ),
    );
  }
}
