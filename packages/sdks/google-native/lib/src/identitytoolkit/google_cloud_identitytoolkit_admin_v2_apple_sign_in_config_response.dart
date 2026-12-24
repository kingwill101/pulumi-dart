// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_code_flow_config_response.dart';

/// Additional config for SignInWithApple.
class const GoogleCloudIdentitytoolkitAdminV2AppleSignInConfigResponse({
  /// A list of Bundle ID's usable by this project
  required final pulumi.Input<List<String>> bundleIds,
  required final pulumi.Input<
    GoogleCloudIdentitytoolkitAdminV2CodeFlowConfigResponse
  >
  codeFlowConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleIds': bundleIds,
      'codeFlowConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudIdentitytoolkitAdminV2CodeFlowConfigResponse,
            Map<String, dynamic>
          >(codeFlowConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleIds: pulumi.decodeInput(
        map['bundleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      codeFlowConfig: pulumi.decodeObjectInput(
        map['codeFlowConfig'],
        GoogleCloudIdentitytoolkitAdminV2CodeFlowConfigResponse.fromMap,
      ),
    );
  }
}
