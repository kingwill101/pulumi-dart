// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_static_web_app_function_app_registration_static_web_app_function_app_registration_args_doc}
/// The set of arguments for StaticWebAppFunctionAppRegistration.
/// {@endtemplate}
/// {@macro pulumi_appservice_static_web_app_function_app_registration_static_web_app_function_app_registration_args_doc}
class const StaticWebAppFunctionAppRegistrationArgs({
  /// The ID of a Linux or Windows Function App to connect to the Static Web App as a Backend. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Only one Function App can be connected to a Static Web App. Multiple Function Apps are not currently supported.
  ///
  /// &gt; **Note:** Connecting a Function App resource to a Static Web App resource updates the Function App to use AuthV2 and configures the `azureStaticWebAppV2` which may need to be accounted for by the use of `ignoreChanges` depending on the existing `authSettingsV2` configuration of the target Function App.
  required final pulumi.Input<String> functionAppId,

  /// The ID of the Static Web App to register the Function App to as a backend. Changing this forces a new resource to be created.
  required final pulumi.Input<String> staticWebAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionAppId': functionAppId,
      'staticWebAppId': staticWebAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionAppId: pulumi.decodeInput(
        map['functionAppId'],
        pulumi.decodeString,
      ),
      staticWebAppId: pulumi.decodeInput(
        map['staticWebAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
