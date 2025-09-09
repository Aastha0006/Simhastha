import 'package:astra_server/astra_server.dart';

final Map<String, AccessObject> accessObjects = {
  'user': const AccessObject.base(ownersField: 'id'),
  'location': const AccessObject.base(),
  'report': const AccessObject.base(),
  'badges': const AccessObject.base(),
  'timetable': const AccessObject.base(),
  'parking': const AccessObject.base(),
  'parkingArea': const AccessObject.base(),
  'tags': const AccessObject.base(),
  'role': const AccessObject.base(),
  'alertRule': const AccessObject.base(),
  'alert': const AccessObject.base(),
  'ticket': const AccessObject.base(),
  'escalationPolicy': const AccessObject.base(),
  'alertNotification': const AccessObject.base(),
  'point': const AccessObject.bound(
      parents: ['location'],
      parentsBacklink:
          "(with point := (select Point filter .id = <uuid>\$objectId), select assert_single(point.<position[is Location]))"),
  'permission': const AccessObject.bound(
      parents: ['role'],
      parentsBacklink:
          "(with permission := (select Permission filter .id = <uuid>\$objectId), select assert_single(permission.<permissions[is Role]))",
      isSelfScoped: true),
  'escalationPolicyEscalation': const AccessObject.bound(
      parents: ['escalationPolicy'],
      parentsBacklink:
          "(with escalationPolicyEscalation := (select EscalationPolicyEscalation filter .id = <uuid>\$objectId), select assert_single(escalationPolicyEscalation.<escalations[is EscalationPolicy]))"),
  'ticketMessage': const AccessObject.bound(
      parents: ['ticket'],
      parentsBacklink:
          "(with ticketMessage := (select TicketMessage filter .id = <uuid>\$objectId), select assert_single(ticketMessage.<messages[is Ticket]))"),
};
