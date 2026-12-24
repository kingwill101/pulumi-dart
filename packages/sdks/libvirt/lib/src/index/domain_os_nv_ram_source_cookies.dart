// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_cookies_cookie.dart';

class const DomainOsNvRamSourceCookies({
  /// Configures cookies for the backing store source, allowing additional parameters for storage.
  final pulumi.Input<List<DomainOsNvRamSourceCookiesCookie>?>? cookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainOsNvRamSourceCookiesCookie>,
            List<Map<String, dynamic>>
          >(
            cookies,
            (value) =>
                pulumi.Input.encodeList<
                  DomainOsNvRamSourceCookiesCookie,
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
          DomainOsNvRamSourceCookiesCookie.fromMap,
        ),
      ),
    );
  }
}
