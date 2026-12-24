// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppCampaignHook({
  /// Lambda function name or ARN to be called for delivery. Conflicts with `webUrl`.
  final pulumi.Input<String?>? lambdaFunctionName,

  /// What mode Lambda should be invoked in. Valid values for this parameter are `DELIVERY`, `FILTER`.
  final pulumi.Input<String?>? mode,

  /// Web URL to call for hook. If the URL has authentication specified it will be added as authentication to the request. Conflicts with `lambdaFunctionName`.
  final pulumi.Input<String?>? webUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaFunctionName': ?lambdaFunctionName,
      'mode': ?mode,
      'webUrl': ?webUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaFunctionName: pulumi.decodeOptionalInput(
        map['lambdaFunctionName'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      webUrl: pulumi.decodeOptionalInput(map['webUrl'], pulumi.decodeString),
    );
  }
}
