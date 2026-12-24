// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_required_resource_access_resource_access.dart';

class const ApplicationRequiredResourceAccess({
  /// A collection of `resourceAccess` blocks as documented below, describing OAuth2.0 permission scopes and app roles that the application requires from the specified resource.
  required final pulumi.Input<
    List<ApplicationRequiredResourceAccessResourceAccess>
  >
  resourceAccesses,

  /// The unique identifier for the resource that the application requires access to. This should be the Application ID of the target application.
  ///
  /// &gt; **Note:** Documentation on `resourceAppId` values for Microsoft APIs can be difficult to find, but you can use the [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/ad/sp?view=azure-cli-latest#az_ad_sp_list) to find them. (e.g. `az ad sp list --display-name "Microsoft Graph" --query '[].{appDisplayName:appDisplayName, appId:appId}'`)
  required final pulumi.Input<String> resourceAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceAccesses':
          pulumi.Input.mapInputValue<
            List<ApplicationRequiredResourceAccessResourceAccess>,
            List<Map<String, dynamic>>
          >(
            resourceAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationRequiredResourceAccessResourceAccess,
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
          ApplicationRequiredResourceAccessResourceAccess.fromMap,
        ),
      ),
      resourceAppId: pulumi.decodeInput(
        map['resourceAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
