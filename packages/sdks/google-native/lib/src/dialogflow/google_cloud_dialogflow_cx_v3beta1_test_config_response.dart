// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents configurations for a test case.
class const GoogleCloudDialogflowCxV3beta1TestConfigResponse({
  /// Flow name to start the test case with. Format: `projects//locations//agents//flows/`. Only one of `flow` and `page` should be set to indicate the starting point of the test case. If both are set, `page` takes precedence over `flow`. If neither is set, the test case will start with start page on the default start flow.
  required final pulumi.Input<String> flow,

  /// The page to start the test case with. Format: `projects//locations//agents//flows//pages/`. Only one of `flow` and `page` should be set to indicate the starting point of the test case. If both are set, `page` takes precedence over `flow`. If neither is set, the test case will start with start page on the default start flow.
  required final pulumi.Input<String> page,

  /// Session parameters to be compared when calculating differences.
  required final pulumi.Input<List<String>> trackingParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flow': flow,
      'page': page,
      'trackingParameters': trackingParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flow: pulumi.decodeInput(map['flow'], pulumi.decodeString),
      page: pulumi.decodeInput(map['page'], pulumi.decodeString),
      trackingParameters: pulumi.decodeInput(
        map['trackingParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
