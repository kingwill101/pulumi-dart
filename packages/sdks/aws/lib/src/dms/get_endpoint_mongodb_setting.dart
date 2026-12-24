// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointMongodbSetting({
  required final pulumi.Input<String> authMechanism,
  required final pulumi.Input<String> authSource,
  required final pulumi.Input<String> authType,
  required final pulumi.Input<String> docsToInvestigate,
  required final pulumi.Input<String> extractDocId,
  required final pulumi.Input<String> nestingLevel,
  required final pulumi.Input<bool> useUpdateLookup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMechanism': authMechanism,
      'authSource': authSource,
      'authType': authType,
      'docsToInvestigate': docsToInvestigate,
      'extractDocId': extractDocId,
      'nestingLevel': nestingLevel,
      'useUpdateLookup': useUpdateLookup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMechanism: pulumi.decodeInput(
        map['authMechanism'],
        pulumi.decodeString,
      ),
      authSource: pulumi.decodeInput(map['authSource'], pulumi.decodeString),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      docsToInvestigate: pulumi.decodeInput(
        map['docsToInvestigate'],
        pulumi.decodeString,
      ),
      extractDocId: pulumi.decodeInput(
        map['extractDocId'],
        pulumi.decodeString,
      ),
      nestingLevel: pulumi.decodeInput(
        map['nestingLevel'],
        pulumi.decodeString,
      ),
      useUpdateLookup: pulumi.decodeInput(
        map['useUpdateLookup'],
        pulumi.decodeBool,
      ),
    );
  }
}
