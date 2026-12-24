// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_cookies_cookie.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceCookies({
  /// Configures cookies for the backing store source, allowing additional parameters for storage.
  final pulumi.Input<
    List<DomainDevicesDiskMirrorBackingStoreSourceCookiesCookie>?
  >?
  cookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskMirrorBackingStoreSourceCookiesCookie>,
            List<Map<String, dynamic>>
          >(
            cookies,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskMirrorBackingStoreSourceCookiesCookie,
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
          DomainDevicesDiskMirrorBackingStoreSourceCookiesCookie.fromMap,
        ),
      ),
    );
  }
}
