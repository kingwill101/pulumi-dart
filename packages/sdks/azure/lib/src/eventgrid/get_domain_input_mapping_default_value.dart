// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainInputMappingDefaultValue({
  /// Specifies the default data version of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> dataVersion,

  /// Specifies the default event type of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> eventType,

  /// Specifies the default subject of the EventGrid Event associated with the domain.
  required final pulumi.Input<String> subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataVersion': dataVersion,
      'eventType': eventType,
      'subject': subject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataVersion: pulumi.decodeInput(map['dataVersion'], pulumi.decodeString),
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
    );
  }
}
