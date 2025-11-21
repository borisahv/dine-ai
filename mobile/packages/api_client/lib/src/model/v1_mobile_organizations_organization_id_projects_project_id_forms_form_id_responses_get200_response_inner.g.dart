// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_mobile_organizations_organization_id_projects_project_id_forms_form_id_responses_get200_response_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
    extends V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner {
  @override
  final String? id;
  @override
  final V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedBy?
      submittedBy;
  @override
  final DateTime? updatedAt;

  factory _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner(
          [void Function(
                  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder)?
              updates]) =>
      (new V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder()
            ..update(updates))
          ._build();

  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner._(
      {this.id, this.submittedBy, this.updatedAt})
      : super._();

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
      rebuild(
              void Function(
                      V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder
      toBuilder() =>
          new V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner &&
        id == other.id &&
        submittedBy == other.submittedBy &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, submittedBy.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner')
          ..add('id', id)
          ..add('submittedBy', submittedBy)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder
    implements
        Builder<
            V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner,
            V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder> {
  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder?
      _submittedBy;
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder
      get submittedBy => _$this._submittedBy ??=
          new V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder();
  set submittedBy(
          V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerSubmittedByBuilder?
              submittedBy) =>
      _$this._submittedBy = submittedBy;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder() {
    V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
        ._defaults(this);
  }

  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _submittedBy = $v.submittedBy?.toBuilder();
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner;
  }

  @override
  void update(
      void Function(
              V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
      build() => _build();

  _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
      _build() {
    _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
        _$result;
    try {
      _$result = _$v ??
          new _$V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner
              ._(
            id: id,
            submittedBy: _submittedBy?.build(),
            updatedAt: updatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'submittedBy';
        _submittedBy?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1MobileOrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesGet200ResponseInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
