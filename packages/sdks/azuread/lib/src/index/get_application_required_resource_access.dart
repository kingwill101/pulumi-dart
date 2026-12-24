// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_required_resource_access_resource_access.dart';

class const GetApplicationRequiredResourceAccess({
  /// A collection of `resourceAccess` blocks as documented below, describing OAuth2.0 permission scopes and app roles that the application requires from the specified resource.
  required final pulumi.Input<
    List<GetApplicationRequiredResourceAccessResourceAccess>
  >
  resourceAccesses,

  /// The unique identifier for the resource that the application requires access to. This is the Application ID of the target application.
  required final pulumi.Input<String> resourceAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceAccesses':
          pulumi.Input.mapInputValue<
            List<GetApplicationRequiredResourceAccessResourceAccess>,
            List<Map<String, dynamic>>
          >(
            resourceAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationRequiredResourceAccessResourceAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceAppId': resourceAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceAccesses: pulumi.decodeInput(
        map['resourceAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationRequiredResourceAccessResourceAccess.fromMap,
        ),
      ),
      resourceAppId: pulumi.decodeInput(
        map['resourceAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
