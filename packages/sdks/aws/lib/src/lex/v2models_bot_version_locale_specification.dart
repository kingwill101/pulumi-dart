// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsBotVersionLocaleSpecification({
  required final pulumi.Input<String> sourceBotVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceBotVersion': sourceBotVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceBotVersion: pulumi.decodeInput(
        map['sourceBotVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
