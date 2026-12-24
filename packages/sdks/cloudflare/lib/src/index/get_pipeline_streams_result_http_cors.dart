// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineStreamsResultHttpCors({
  required final pulumi.Input<List<String>> origins,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'origins': origins};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      origins: pulumi.decodeInput(
        map['origins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
