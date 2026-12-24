// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_association_config_request_body.dart';

class const WebAclAssociationConfig({
  /// Customizes the request body that your protected resource forward to AWS WAF for inspection. See `requestBody` below for details.
  final pulumi.Input<List<WebAclAssociationConfigRequestBody>?>? requestBodies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestBodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclAssociationConfigRequestBody>,
            List<Map<String, dynamic>>
          >(
            requestBodies,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclAssociationConfigRequestBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestBodies: pulumi.decodeOptionalInput(
        map['requestBodies'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclAssociationConfigRequestBody.fromMap,
        ),
      ),
    );
  }
}
