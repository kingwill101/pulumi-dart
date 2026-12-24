// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_source_custom_log_source_resource_attribute.dart';
import 'subscriber_source_custom_log_source_resource_provider.dart';

class const SubscriberSourceCustomLogSourceResource({
  /// The attributes of the third-party custom source. See `attributes` Block below.
  final pulumi.Input<List<SubscriberSourceCustomLogSourceResourceAttribute>?>?
  attributes,

  /// The details of the log provider for the third-party custom source. See `provider` Block below.
  final pulumi.Input<List<SubscriberSourceCustomLogSourceResourceProvider>?>?
  providers,

  /// The name for a third-party custom source. This must be a Regionally unique value.
  required final pulumi.Input<String> sourceName,

  /// The version for a third-party custom source. This must be a Regionally unique value.
  final pulumi.Input<String?>? sourceVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriberSourceCustomLogSourceResourceAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriberSourceCustomLogSourceResourceAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'providers':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriberSourceCustomLogSourceResourceProvider>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriberSourceCustomLogSourceResourceProvider,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceName': sourceName,
      'sourceVersion': ?sourceVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriberSourceCustomLogSourceResourceAttribute.fromMap,
        ),
      ),
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriberSourceCustomLogSourceResourceProvider.fromMap,
        ),
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceVersion: pulumi.decodeOptionalInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
