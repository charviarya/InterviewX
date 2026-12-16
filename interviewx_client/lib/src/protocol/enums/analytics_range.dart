/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

enum AnalyticsRange implements _isc.SerializableModel {
  days7,
  days30,
  days90,
  allTime;

  static AnalyticsRange fromJson(String name) {
    switch (name) {
      case 'days7':
        return AnalyticsRange.days7;
      case 'days30':
        return AnalyticsRange.days30;
      case 'days90':
        return AnalyticsRange.days90;
      case 'allTime':
        return AnalyticsRange.allTime;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "AnalyticsRange"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
