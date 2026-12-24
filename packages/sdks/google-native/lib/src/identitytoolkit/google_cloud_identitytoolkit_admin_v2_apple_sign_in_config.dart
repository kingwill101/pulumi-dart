// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_code_flow_config.dart';

/// Additional config for SignInWithApple.
class const GoogleCloudIdentitytoolkitAdminV2AppleSignInConfig({
  /// A list of Bundle ID's usable by this project
  final pulumi.Input<List<String>?>? bundleIds,
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2CodeFlowConfig?>?
  codeFlowConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleIds': ?bundleIds,
      'codeFlowConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2CodeFlowConfig,
            Map<String, dynamic>
          >(codeFlowConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleIds: pulumi.decodeOptionalInput(
        map['bundleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      codeFlowConfig: pulumi.decodeOptionalObjectInput(
        map['codeFlowConfig'],
        GoogleCloudIdentitytoolkitAdminV2CodeFlowConfig.fromMap,
      ),
    );
  }
}
