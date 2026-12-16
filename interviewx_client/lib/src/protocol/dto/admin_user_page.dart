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
import 'package:interviewx_client/src/protocol/protocol.dart' as _i2oid16p;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../dto/admin_user_row.dart' as _ix4hog8d;

abstract class AdminUserPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminUserPage._({
    required this.items,
    required this.total,
  });

  factory AdminUserPage({
    required List<_ix4hog8d.AdminUserRow> items,
    required int total,
  }) = _AdminUserPageImpl;

  factory AdminUserPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminUserPage(
      items: _i2oid16p.Protocol().deserialize<List<_ix4hog8d.AdminUserRow>>(
        jsonSerialization['items'],
      ),
      total: jsonSerialization['total'] as int,
    );
  }

  List<_ix4hog8d.AdminUserRow> items;

  int total;

  /// Returns a shallow copy of this [AdminUserPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminUserPage copyWith({
    List<_ix4hog8d.AdminUserRow>? items,
    int? total,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminUserPage',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'total': total,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminUserPage',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'total': total,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminUserPageImpl extends AdminUserPage {
  _AdminUserPageImpl({
    required List<_ix4hog8d.AdminUserRow> items,
    required int total,
  }) : super._(
         items: items,
         total: total,
       );

  /// Returns a shallow copy of this [AdminUserPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminUserPage copyWith({
    List<_ix4hog8d.AdminUserRow>? items,
    int? total,
  }) {
    return AdminUserPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      total: total ?? this.total,
    );
  }
}
