// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_data_protection_config_data_protection.dart';

class const WebAclDataProtectionConfig({
  /// Block for data protection configurations for specific web request field types. See `dataProtection` block for details.
  final pulumi.Input<List<WebAclDataProtectionConfigDataProtection>?>?
  dataProtections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataProtections':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclDataProtectionConfigDataProtection>,
            List<Map<String, dynamic>>
          >(
            dataProtections,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclDataProtectionConfigDataProtection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataProtections: pulumi.decodeOptionalInput(
        map['dataProtections'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclDataProtectionConfigDataProtection.fromMap,
        ),
      ),
    );
  }
}
