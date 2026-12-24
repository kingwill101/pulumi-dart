// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_cookies_cookie.dart';

class const DomainDevicesDiskBackingStoreSourceCookies({
  /// Configures cookies for the backing store source, allowing additional parameters for storage.
  final pulumi.Input<List<DomainDevicesDiskBackingStoreSourceCookiesCookie>?>?
  cookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskBackingStoreSourceCookiesCookie>,
            List<Map<String, dynamic>>
          >(
            cookies,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskBackingStoreSourceCookiesCookie,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookies: pulumi.decodeOptionalInput(
        map['cookies'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesDiskBackingStoreSourceCookiesCookie.fromMap,
        ),
      ),
    );
  }
}
