/*
 * London Stock Exchange Market Data
 *
 * Generated from the binary model. Every record is a run of fields, and spin checks the two
 * claims the model's rules call for: that encoding a record writes the bytes its fields say,
 * and that decoding those bytes gives the record back and consumes exactly what was written.
 *
 * A field is the bytes it occupies. Nothing is read as an integer: spin evaluates an int in
 * 32 bits, as TLC does, so a field wider than that has no range a checker could enumerate,
 * and bytes are exact at any width. No rule stated here depends on a value.
 *
 * Each record is checked at four patterns: every byte zero, every byte the space a text
 * field pads with, every byte with all bits set, and the ramp - each byte holding where it
 * lies, which is what catches a field written or read out of place.
 *
 * What this definition does not state, and the model does:
 *   - a run filling what frames it
 *   - a block whose stated length holds more than its fields
 *   - a run counted by a field
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 74

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Binary Packet Header: 20 bytes ------------------------------------------ */

/* Standard technical header included in all packets sent */
typedef BinaryPacketHeader {
  byte msg_seq_num[8];
  byte sending_time[8];
  byte hdr_len;
  byte hdr_ver;
  byte packet_len[2]
};

int binary_packet_header_at;

/* every byte of Binary Packet Header set to one value */
inline fill_binary_packet_header(binary_packet_header_record, binary_packet_header_value) {
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> binary_packet_header_record.msg_seq_num[binary_packet_header_at] = binary_packet_header_value; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> binary_packet_header_record.sending_time[binary_packet_header_at] = binary_packet_header_value; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_record.hdr_len = binary_packet_header_value;
  binary_packet_header_record.hdr_ver = binary_packet_header_value;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 2 -> binary_packet_header_record.packet_len[binary_packet_header_at] = binary_packet_header_value; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Binary Packet Header set to where it lies, so a field read out of place says so */
inline ramp_binary_packet_header(binary_packet_header_record, binary_packet_header_base) {
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> binary_packet_header_record.msg_seq_num[binary_packet_header_at] = (binary_packet_header_base + 0 + binary_packet_header_at + 1) % 256; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> binary_packet_header_record.sending_time[binary_packet_header_at] = (binary_packet_header_base + 8 + binary_packet_header_at + 1) % 256; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_record.hdr_len = (binary_packet_header_base + 16 + 1) % 256;
  binary_packet_header_record.hdr_ver = (binary_packet_header_base + 17 + 1) % 256;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 2 -> binary_packet_header_record.packet_len[binary_packet_header_at] = (binary_packet_header_base + 18 + binary_packet_header_at + 1) % 256; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  skip
}

/* Binary Packet Header to the wire, 20 bytes from where the cursor stands */
inline encode_binary_packet_header(binary_packet_header_record) {
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> wire[at] = binary_packet_header_record.msg_seq_num[binary_packet_header_at]; at = at + 1; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> wire[at] = binary_packet_header_record.sending_time[binary_packet_header_at]; at = at + 1; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  wire[at] = binary_packet_header_record.hdr_len; at = at + 1;
  wire[at] = binary_packet_header_record.hdr_ver; at = at + 1;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 2 -> wire[at] = binary_packet_header_record.packet_len[binary_packet_header_at]; at = at + 1; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  skip
}

/* Binary Packet Header off the wire, 20 bytes from where the cursor stands */
inline decode_binary_packet_header(binary_packet_header_record) {
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> binary_packet_header_record.msg_seq_num[binary_packet_header_at] = wire[at]; at = at + 1; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> binary_packet_header_record.sending_time[binary_packet_header_at] = wire[at]; at = at + 1; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_record.hdr_len = wire[at]; at = at + 1;
  binary_packet_header_record.hdr_ver = wire[at]; at = at + 1;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 2 -> binary_packet_header_record.packet_len[binary_packet_header_at] = wire[at]; at = at + 1; binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Binary Packet Header is what was written, byte for byte */
inline equal_binary_packet_header(binary_packet_header_read, binary_packet_header_written) {
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> assert(binary_packet_header_read.msg_seq_num[binary_packet_header_at] == binary_packet_header_written.msg_seq_num[binary_packet_header_at]); binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 8 -> assert(binary_packet_header_read.sending_time[binary_packet_header_at] == binary_packet_header_written.sending_time[binary_packet_header_at]); binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  assert(binary_packet_header_read.hdr_len == binary_packet_header_written.hdr_len);
  assert(binary_packet_header_read.hdr_ver == binary_packet_header_written.hdr_ver);
  binary_packet_header_at = 0;
  do
  :: binary_packet_header_at < 2 -> assert(binary_packet_header_read.packet_len[binary_packet_header_at] == binary_packet_header_written.packet_len[binary_packet_header_at]); binary_packet_header_at = binary_packet_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Sbe Header: 8 bytes ----------------------------------------------------- */

/* Simple Binary Encoding Header */
typedef SbeHeader {
  byte block_length[2];
  byte template_id[2];
  byte schema_id[2];
  byte version[2]
};

int sbe_header_at;

/* every byte of Sbe Header set to one value */
inline fill_sbe_header(sbe_header_record, sbe_header_value) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Sbe Header set to where it lies, so a field read out of place says so */
inline ramp_sbe_header(sbe_header_record, sbe_header_base) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = (sbe_header_base + 0 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = (sbe_header_base + 2 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = (sbe_header_base + 4 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = (sbe_header_base + 6 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sbe Header to the wire, 8 bytes from where the cursor stands */
inline encode_sbe_header(sbe_header_record) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.block_length[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.template_id[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.schema_id[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.version[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sbe Header off the wire, 8 bytes from where the cursor stands */
inline decode_sbe_header(sbe_header_record) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Sbe Header is what was written, byte for byte */
inline equal_sbe_header(sbe_header_read, sbe_header_written) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.block_length[sbe_header_at] == sbe_header_written.block_length[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.template_id[sbe_header_at] == sbe_header_written.template_id[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.schema_id[sbe_header_at] == sbe_header_written.schema_id[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.version[sbe_header_at] == sbe_header_written.version[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Group Size: 4 bytes ----------------------------------------------------- */

/* Repeating group dimensions */
typedef GroupSize {
  byte block_length[2];
  byte num_in_group[2]
};

int group_size_at;

/* every byte of Group Size set to one value */
inline fill_group_size(group_size_record, group_size_value) {
  group_size_at = 0;
  do
  :: group_size_at < 2 -> group_size_record.block_length[group_size_at] = group_size_value; group_size_at = group_size_at + 1
  :: else -> break
  od;
  group_size_at = 0;
  do
  :: group_size_at < 2 -> group_size_record.num_in_group[group_size_at] = group_size_value; group_size_at = group_size_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Group Size set to where it lies, so a field read out of place says so */
inline ramp_group_size(group_size_record, group_size_base) {
  group_size_at = 0;
  do
  :: group_size_at < 2 -> group_size_record.block_length[group_size_at] = (group_size_base + 0 + group_size_at + 1) % 256; group_size_at = group_size_at + 1
  :: else -> break
  od;
  group_size_at = 0;
  do
  :: group_size_at < 2 -> group_size_record.num_in_group[group_size_at] = (group_size_base + 2 + group_size_at + 1) % 256; group_size_at = group_size_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size to the wire, 4 bytes from where the cursor stands */
inline encode_group_size(group_size_record) {
  group_size_at = 0;
  do
  :: group_size_at < 2 -> wire[at] = group_size_record.block_length[group_size_at]; at = at + 1; group_size_at = group_size_at + 1
  :: else -> break
  od;
  group_size_at = 0;
  do
  :: group_size_at < 2 -> wire[at] = group_size_record.num_in_group[group_size_at]; at = at + 1; group_size_at = group_size_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size off the wire, 4 bytes from where the cursor stands */
inline decode_group_size(group_size_record) {
  group_size_at = 0;
  do
  :: group_size_at < 2 -> group_size_record.block_length[group_size_at] = wire[at]; at = at + 1; group_size_at = group_size_at + 1
  :: else -> break
  od;
  group_size_at = 0;
  do
  :: group_size_at < 2 -> group_size_record.num_in_group[group_size_at] = wire[at]; at = at + 1; group_size_at = group_size_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Group Size is what was written, byte for byte */
inline equal_group_size(group_size_read, group_size_written) {
  group_size_at = 0;
  do
  :: group_size_at < 2 -> assert(group_size_read.block_length[group_size_at] == group_size_written.block_length[group_size_at]); group_size_at = group_size_at + 1
  :: else -> break
  od;
  group_size_at = 0;
  do
  :: group_size_at < 2 -> assert(group_size_read.num_in_group[group_size_at] == group_size_written.num_in_group[group_size_at]); group_size_at = group_size_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Trade Date: 4 bytes ----------------------------------------------------- */

/* Trade */
typedef TradeDate {
  byte year[2];
  byte month;
  byte day
};

int trade_date_at;

/* every byte of Trade Date set to one value */
inline fill_trade_date(trade_date_record, trade_date_value) {
  trade_date_at = 0;
  do
  :: trade_date_at < 2 -> trade_date_record.year[trade_date_at] = trade_date_value; trade_date_at = trade_date_at + 1
  :: else -> break
  od;
  trade_date_record.month = trade_date_value;
  trade_date_record.day = trade_date_value;
  skip
}

/* each byte of Trade Date set to where it lies, so a field read out of place says so */
inline ramp_trade_date(trade_date_record, trade_date_base) {
  trade_date_at = 0;
  do
  :: trade_date_at < 2 -> trade_date_record.year[trade_date_at] = (trade_date_base + 0 + trade_date_at + 1) % 256; trade_date_at = trade_date_at + 1
  :: else -> break
  od;
  trade_date_record.month = (trade_date_base + 2 + 1) % 256;
  trade_date_record.day = (trade_date_base + 3 + 1) % 256;
  skip
}

/* Trade Date to the wire, 4 bytes from where the cursor stands */
inline encode_trade_date(trade_date_record) {
  trade_date_at = 0;
  do
  :: trade_date_at < 2 -> wire[at] = trade_date_record.year[trade_date_at]; at = at + 1; trade_date_at = trade_date_at + 1
  :: else -> break
  od;
  wire[at] = trade_date_record.month; at = at + 1;
  wire[at] = trade_date_record.day; at = at + 1;
  skip
}

/* Trade Date off the wire, 4 bytes from where the cursor stands */
inline decode_trade_date(trade_date_record) {
  trade_date_at = 0;
  do
  :: trade_date_at < 2 -> trade_date_record.year[trade_date_at] = wire[at]; at = at + 1; trade_date_at = trade_date_at + 1
  :: else -> break
  od;
  trade_date_record.month = wire[at]; at = at + 1;
  trade_date_record.day = wire[at]; at = at + 1;
  skip
}

/* what was read of Trade Date is what was written, byte for byte */
inline equal_trade_date(trade_date_read, trade_date_written) {
  trade_date_at = 0;
  do
  :: trade_date_at < 2 -> assert(trade_date_read.year[trade_date_at] == trade_date_written.year[trade_date_at]); trade_date_at = trade_date_at + 1
  :: else -> break
  od;
  assert(trade_date_read.month == trade_date_written.month);
  assert(trade_date_read.day == trade_date_written.day);
  skip
}

/* ---- Settl Date: 4 bytes ----------------------------------------------------- */

/* Instrument list and definition */
typedef SettlDate {
  byte year[2];
  byte month;
  byte day
};

int settl_date_at;

/* every byte of Settl Date set to one value */
inline fill_settl_date(settl_date_record, settl_date_value) {
  settl_date_at = 0;
  do
  :: settl_date_at < 2 -> settl_date_record.year[settl_date_at] = settl_date_value; settl_date_at = settl_date_at + 1
  :: else -> break
  od;
  settl_date_record.month = settl_date_value;
  settl_date_record.day = settl_date_value;
  skip
}

/* each byte of Settl Date set to where it lies, so a field read out of place says so */
inline ramp_settl_date(settl_date_record, settl_date_base) {
  settl_date_at = 0;
  do
  :: settl_date_at < 2 -> settl_date_record.year[settl_date_at] = (settl_date_base + 0 + settl_date_at + 1) % 256; settl_date_at = settl_date_at + 1
  :: else -> break
  od;
  settl_date_record.month = (settl_date_base + 2 + 1) % 256;
  settl_date_record.day = (settl_date_base + 3 + 1) % 256;
  skip
}

/* Settl Date to the wire, 4 bytes from where the cursor stands */
inline encode_settl_date(settl_date_record) {
  settl_date_at = 0;
  do
  :: settl_date_at < 2 -> wire[at] = settl_date_record.year[settl_date_at]; at = at + 1; settl_date_at = settl_date_at + 1
  :: else -> break
  od;
  wire[at] = settl_date_record.month; at = at + 1;
  wire[at] = settl_date_record.day; at = at + 1;
  skip
}

/* Settl Date off the wire, 4 bytes from where the cursor stands */
inline decode_settl_date(settl_date_record) {
  settl_date_at = 0;
  do
  :: settl_date_at < 2 -> settl_date_record.year[settl_date_at] = wire[at]; at = at + 1; settl_date_at = settl_date_at + 1
  :: else -> break
  od;
  settl_date_record.month = wire[at]; at = at + 1;
  settl_date_record.day = wire[at]; at = at + 1;
  skip
}

/* what was read of Settl Date is what was written, byte for byte */
inline equal_settl_date(settl_date_read, settl_date_written) {
  settl_date_at = 0;
  do
  :: settl_date_at < 2 -> assert(settl_date_read.year[settl_date_at] == settl_date_written.year[settl_date_at]); settl_date_at = settl_date_at + 1
  :: else -> break
  od;
  assert(settl_date_read.month == settl_date_written.month);
  assert(settl_date_read.day == settl_date_written.day);
  skip
}

/* ---- Snapshot Conflation Interval: 5 bytes ----------------------------------- */

/* Instrument list and definition */
typedef SnapshotConflationInterval {
  byte hour;
  byte minute;
  byte second;
  byte millisecond[2]
};

int snapshot_conflation_interval_at;

/* every byte of Snapshot Conflation Interval set to one value */
inline fill_snapshot_conflation_interval(snapshot_conflation_interval_record, snapshot_conflation_interval_value) {
  snapshot_conflation_interval_record.hour = snapshot_conflation_interval_value;
  snapshot_conflation_interval_record.minute = snapshot_conflation_interval_value;
  snapshot_conflation_interval_record.second = snapshot_conflation_interval_value;
  snapshot_conflation_interval_at = 0;
  do
  :: snapshot_conflation_interval_at < 2 -> snapshot_conflation_interval_record.millisecond[snapshot_conflation_interval_at] = snapshot_conflation_interval_value; snapshot_conflation_interval_at = snapshot_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Snapshot Conflation Interval set to where it lies, so a field read out of place says so */
inline ramp_snapshot_conflation_interval(snapshot_conflation_interval_record, snapshot_conflation_interval_base) {
  snapshot_conflation_interval_record.hour = (snapshot_conflation_interval_base + 0 + 1) % 256;
  snapshot_conflation_interval_record.minute = (snapshot_conflation_interval_base + 1 + 1) % 256;
  snapshot_conflation_interval_record.second = (snapshot_conflation_interval_base + 2 + 1) % 256;
  snapshot_conflation_interval_at = 0;
  do
  :: snapshot_conflation_interval_at < 2 -> snapshot_conflation_interval_record.millisecond[snapshot_conflation_interval_at] = (snapshot_conflation_interval_base + 3 + snapshot_conflation_interval_at + 1) % 256; snapshot_conflation_interval_at = snapshot_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Snapshot Conflation Interval to the wire, 5 bytes from where the cursor stands */
inline encode_snapshot_conflation_interval(snapshot_conflation_interval_record) {
  wire[at] = snapshot_conflation_interval_record.hour; at = at + 1;
  wire[at] = snapshot_conflation_interval_record.minute; at = at + 1;
  wire[at] = snapshot_conflation_interval_record.second; at = at + 1;
  snapshot_conflation_interval_at = 0;
  do
  :: snapshot_conflation_interval_at < 2 -> wire[at] = snapshot_conflation_interval_record.millisecond[snapshot_conflation_interval_at]; at = at + 1; snapshot_conflation_interval_at = snapshot_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Snapshot Conflation Interval off the wire, 5 bytes from where the cursor stands */
inline decode_snapshot_conflation_interval(snapshot_conflation_interval_record) {
  snapshot_conflation_interval_record.hour = wire[at]; at = at + 1;
  snapshot_conflation_interval_record.minute = wire[at]; at = at + 1;
  snapshot_conflation_interval_record.second = wire[at]; at = at + 1;
  snapshot_conflation_interval_at = 0;
  do
  :: snapshot_conflation_interval_at < 2 -> snapshot_conflation_interval_record.millisecond[snapshot_conflation_interval_at] = wire[at]; at = at + 1; snapshot_conflation_interval_at = snapshot_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Snapshot Conflation Interval is what was written, byte for byte */
inline equal_snapshot_conflation_interval(snapshot_conflation_interval_read, snapshot_conflation_interval_written) {
  assert(snapshot_conflation_interval_read.hour == snapshot_conflation_interval_written.hour);
  assert(snapshot_conflation_interval_read.minute == snapshot_conflation_interval_written.minute);
  assert(snapshot_conflation_interval_read.second == snapshot_conflation_interval_written.second);
  snapshot_conflation_interval_at = 0;
  do
  :: snapshot_conflation_interval_at < 2 -> assert(snapshot_conflation_interval_read.millisecond[snapshot_conflation_interval_at] == snapshot_conflation_interval_written.millisecond[snapshot_conflation_interval_at]); snapshot_conflation_interval_at = snapshot_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Inc Refresh Conflation Interval: 5 bytes -------------------------------- */

/* Instrument list and definition */
typedef IncRefreshConflationInterval {
  byte hour;
  byte minute;
  byte second;
  byte millisecond[2]
};

int inc_refresh_conflation_interval_at;

/* every byte of Inc Refresh Conflation Interval set to one value */
inline fill_inc_refresh_conflation_interval(inc_refresh_conflation_interval_record, inc_refresh_conflation_interval_value) {
  inc_refresh_conflation_interval_record.hour = inc_refresh_conflation_interval_value;
  inc_refresh_conflation_interval_record.minute = inc_refresh_conflation_interval_value;
  inc_refresh_conflation_interval_record.second = inc_refresh_conflation_interval_value;
  inc_refresh_conflation_interval_at = 0;
  do
  :: inc_refresh_conflation_interval_at < 2 -> inc_refresh_conflation_interval_record.millisecond[inc_refresh_conflation_interval_at] = inc_refresh_conflation_interval_value; inc_refresh_conflation_interval_at = inc_refresh_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Inc Refresh Conflation Interval set to where it lies, so a field read out of place says so */
inline ramp_inc_refresh_conflation_interval(inc_refresh_conflation_interval_record, inc_refresh_conflation_interval_base) {
  inc_refresh_conflation_interval_record.hour = (inc_refresh_conflation_interval_base + 0 + 1) % 256;
  inc_refresh_conflation_interval_record.minute = (inc_refresh_conflation_interval_base + 1 + 1) % 256;
  inc_refresh_conflation_interval_record.second = (inc_refresh_conflation_interval_base + 2 + 1) % 256;
  inc_refresh_conflation_interval_at = 0;
  do
  :: inc_refresh_conflation_interval_at < 2 -> inc_refresh_conflation_interval_record.millisecond[inc_refresh_conflation_interval_at] = (inc_refresh_conflation_interval_base + 3 + inc_refresh_conflation_interval_at + 1) % 256; inc_refresh_conflation_interval_at = inc_refresh_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Inc Refresh Conflation Interval to the wire, 5 bytes from where the cursor stands */
inline encode_inc_refresh_conflation_interval(inc_refresh_conflation_interval_record) {
  wire[at] = inc_refresh_conflation_interval_record.hour; at = at + 1;
  wire[at] = inc_refresh_conflation_interval_record.minute; at = at + 1;
  wire[at] = inc_refresh_conflation_interval_record.second; at = at + 1;
  inc_refresh_conflation_interval_at = 0;
  do
  :: inc_refresh_conflation_interval_at < 2 -> wire[at] = inc_refresh_conflation_interval_record.millisecond[inc_refresh_conflation_interval_at]; at = at + 1; inc_refresh_conflation_interval_at = inc_refresh_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Inc Refresh Conflation Interval off the wire, 5 bytes from where the cursor stands */
inline decode_inc_refresh_conflation_interval(inc_refresh_conflation_interval_record) {
  inc_refresh_conflation_interval_record.hour = wire[at]; at = at + 1;
  inc_refresh_conflation_interval_record.minute = wire[at]; at = at + 1;
  inc_refresh_conflation_interval_record.second = wire[at]; at = at + 1;
  inc_refresh_conflation_interval_at = 0;
  do
  :: inc_refresh_conflation_interval_at < 2 -> inc_refresh_conflation_interval_record.millisecond[inc_refresh_conflation_interval_at] = wire[at]; at = at + 1; inc_refresh_conflation_interval_at = inc_refresh_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Inc Refresh Conflation Interval is what was written, byte for byte */
inline equal_inc_refresh_conflation_interval(inc_refresh_conflation_interval_read, inc_refresh_conflation_interval_written) {
  assert(inc_refresh_conflation_interval_read.hour == inc_refresh_conflation_interval_written.hour);
  assert(inc_refresh_conflation_interval_read.minute == inc_refresh_conflation_interval_written.minute);
  assert(inc_refresh_conflation_interval_read.second == inc_refresh_conflation_interval_written.second);
  inc_refresh_conflation_interval_at = 0;
  do
  :: inc_refresh_conflation_interval_at < 2 -> assert(inc_refresh_conflation_interval_read.millisecond[inc_refresh_conflation_interval_at] == inc_refresh_conflation_interval_written.millisecond[inc_refresh_conflation_interval_at]); inc_refresh_conflation_interval_at = inc_refresh_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Trades Feed Conflation Interval: 5 bytes -------------------------------- */

/* Instrument list and definition */
typedef TradesFeedConflationInterval {
  byte hour;
  byte minute;
  byte second;
  byte millisecond[2]
};

int trades_feed_conflation_interval_at;

/* every byte of Trades Feed Conflation Interval set to one value */
inline fill_trades_feed_conflation_interval(trades_feed_conflation_interval_record, trades_feed_conflation_interval_value) {
  trades_feed_conflation_interval_record.hour = trades_feed_conflation_interval_value;
  trades_feed_conflation_interval_record.minute = trades_feed_conflation_interval_value;
  trades_feed_conflation_interval_record.second = trades_feed_conflation_interval_value;
  trades_feed_conflation_interval_at = 0;
  do
  :: trades_feed_conflation_interval_at < 2 -> trades_feed_conflation_interval_record.millisecond[trades_feed_conflation_interval_at] = trades_feed_conflation_interval_value; trades_feed_conflation_interval_at = trades_feed_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Trades Feed Conflation Interval set to where it lies, so a field read out of place says so */
inline ramp_trades_feed_conflation_interval(trades_feed_conflation_interval_record, trades_feed_conflation_interval_base) {
  trades_feed_conflation_interval_record.hour = (trades_feed_conflation_interval_base + 0 + 1) % 256;
  trades_feed_conflation_interval_record.minute = (trades_feed_conflation_interval_base + 1 + 1) % 256;
  trades_feed_conflation_interval_record.second = (trades_feed_conflation_interval_base + 2 + 1) % 256;
  trades_feed_conflation_interval_at = 0;
  do
  :: trades_feed_conflation_interval_at < 2 -> trades_feed_conflation_interval_record.millisecond[trades_feed_conflation_interval_at] = (trades_feed_conflation_interval_base + 3 + trades_feed_conflation_interval_at + 1) % 256; trades_feed_conflation_interval_at = trades_feed_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Trades Feed Conflation Interval to the wire, 5 bytes from where the cursor stands */
inline encode_trades_feed_conflation_interval(trades_feed_conflation_interval_record) {
  wire[at] = trades_feed_conflation_interval_record.hour; at = at + 1;
  wire[at] = trades_feed_conflation_interval_record.minute; at = at + 1;
  wire[at] = trades_feed_conflation_interval_record.second; at = at + 1;
  trades_feed_conflation_interval_at = 0;
  do
  :: trades_feed_conflation_interval_at < 2 -> wire[at] = trades_feed_conflation_interval_record.millisecond[trades_feed_conflation_interval_at]; at = at + 1; trades_feed_conflation_interval_at = trades_feed_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Trades Feed Conflation Interval off the wire, 5 bytes from where the cursor stands */
inline decode_trades_feed_conflation_interval(trades_feed_conflation_interval_record) {
  trades_feed_conflation_interval_record.hour = wire[at]; at = at + 1;
  trades_feed_conflation_interval_record.minute = wire[at]; at = at + 1;
  trades_feed_conflation_interval_record.second = wire[at]; at = at + 1;
  trades_feed_conflation_interval_at = 0;
  do
  :: trades_feed_conflation_interval_at < 2 -> trades_feed_conflation_interval_record.millisecond[trades_feed_conflation_interval_at] = wire[at]; at = at + 1; trades_feed_conflation_interval_at = trades_feed_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Trades Feed Conflation Interval is what was written, byte for byte */
inline equal_trades_feed_conflation_interval(trades_feed_conflation_interval_read, trades_feed_conflation_interval_written) {
  assert(trades_feed_conflation_interval_read.hour == trades_feed_conflation_interval_written.hour);
  assert(trades_feed_conflation_interval_read.minute == trades_feed_conflation_interval_written.minute);
  assert(trades_feed_conflation_interval_read.second == trades_feed_conflation_interval_written.second);
  trades_feed_conflation_interval_at = 0;
  do
  :: trades_feed_conflation_interval_at < 2 -> assert(trades_feed_conflation_interval_read.millisecond[trades_feed_conflation_interval_at] == trades_feed_conflation_interval_written.millisecond[trades_feed_conflation_interval_at]); trades_feed_conflation_interval_at = trades_feed_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Security Definition Conflation Interval: 5 bytes ------------------------ */

/* Instrument list and definition */
typedef SecurityDefinitionConflationInterval {
  byte hour;
  byte minute;
  byte second;
  byte millisecond[2]
};

int security_definition_conflation_interval_at;

/* every byte of Security Definition Conflation Interval set to one value */
inline fill_security_definition_conflation_interval(security_definition_conflation_interval_record, security_definition_conflation_interval_value) {
  security_definition_conflation_interval_record.hour = security_definition_conflation_interval_value;
  security_definition_conflation_interval_record.minute = security_definition_conflation_interval_value;
  security_definition_conflation_interval_record.second = security_definition_conflation_interval_value;
  security_definition_conflation_interval_at = 0;
  do
  :: security_definition_conflation_interval_at < 2 -> security_definition_conflation_interval_record.millisecond[security_definition_conflation_interval_at] = security_definition_conflation_interval_value; security_definition_conflation_interval_at = security_definition_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Security Definition Conflation Interval set to where it lies, so a field read out of place says so */
inline ramp_security_definition_conflation_interval(security_definition_conflation_interval_record, security_definition_conflation_interval_base) {
  security_definition_conflation_interval_record.hour = (security_definition_conflation_interval_base + 0 + 1) % 256;
  security_definition_conflation_interval_record.minute = (security_definition_conflation_interval_base + 1 + 1) % 256;
  security_definition_conflation_interval_record.second = (security_definition_conflation_interval_base + 2 + 1) % 256;
  security_definition_conflation_interval_at = 0;
  do
  :: security_definition_conflation_interval_at < 2 -> security_definition_conflation_interval_record.millisecond[security_definition_conflation_interval_at] = (security_definition_conflation_interval_base + 3 + security_definition_conflation_interval_at + 1) % 256; security_definition_conflation_interval_at = security_definition_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Security Definition Conflation Interval to the wire, 5 bytes from where the cursor stands */
inline encode_security_definition_conflation_interval(security_definition_conflation_interval_record) {
  wire[at] = security_definition_conflation_interval_record.hour; at = at + 1;
  wire[at] = security_definition_conflation_interval_record.minute; at = at + 1;
  wire[at] = security_definition_conflation_interval_record.second; at = at + 1;
  security_definition_conflation_interval_at = 0;
  do
  :: security_definition_conflation_interval_at < 2 -> wire[at] = security_definition_conflation_interval_record.millisecond[security_definition_conflation_interval_at]; at = at + 1; security_definition_conflation_interval_at = security_definition_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* Security Definition Conflation Interval off the wire, 5 bytes from where the cursor stands */
inline decode_security_definition_conflation_interval(security_definition_conflation_interval_record) {
  security_definition_conflation_interval_record.hour = wire[at]; at = at + 1;
  security_definition_conflation_interval_record.minute = wire[at]; at = at + 1;
  security_definition_conflation_interval_record.second = wire[at]; at = at + 1;
  security_definition_conflation_interval_at = 0;
  do
  :: security_definition_conflation_interval_at < 2 -> security_definition_conflation_interval_record.millisecond[security_definition_conflation_interval_at] = wire[at]; at = at + 1; security_definition_conflation_interval_at = security_definition_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Security Definition Conflation Interval is what was written, byte for byte */
inline equal_security_definition_conflation_interval(security_definition_conflation_interval_read, security_definition_conflation_interval_written) {
  assert(security_definition_conflation_interval_read.hour == security_definition_conflation_interval_written.hour);
  assert(security_definition_conflation_interval_read.minute == security_definition_conflation_interval_written.minute);
  assert(security_definition_conflation_interval_read.second == security_definition_conflation_interval_written.second);
  security_definition_conflation_interval_at = 0;
  do
  :: security_definition_conflation_interval_at < 2 -> assert(security_definition_conflation_interval_read.millisecond[security_definition_conflation_interval_at] == security_definition_conflation_interval_written.millisecond[security_definition_conflation_interval_at]); security_definition_conflation_interval_at = security_definition_conflation_interval_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Security Definition: 74 bytes ------------------------------------------- */

/* Instrument list and definition */
typedef SecurityDefinition {
  byte security_update_action;
  byte last_update_time[8];
  byte symbol[16];
  byte security_id[4];
  byte security_id_source;
  byte security_type;
  SettlDate settl_date;
  byte currency_1[3];
  byte currency_2[3];
  byte rate_precision;
  byte left_dps;
  byte right_dps;
  byte cls;
  byte book_depth_price_threshold[8];
  SnapshotConflationInterval snapshot_conflati_b6iuy3;
  IncRefreshConflationInterval inc_refresh_confl_ef6wt9;
  TradesFeedConflationInterval trades_feed_confl_2lxutl;
  SecurityDefinitionConflationInterval security_definiti_znxa77;
  byte depth_of_book
};

int security_definition_at;

/* every byte of Security Definition set to one value */
inline fill_security_definition(security_definition_record, security_definition_value) {
  security_definition_record.security_update_action = security_definition_value;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> security_definition_record.last_update_time[security_definition_at] = security_definition_value; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 16 -> security_definition_record.symbol[security_definition_at] = security_definition_value; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 4 -> security_definition_record.security_id[security_definition_at] = security_definition_value; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_record.security_id_source = security_definition_value;
  security_definition_record.security_type = security_definition_value;
  fill_settl_date(security_definition_record.settl_date, security_definition_value);
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> security_definition_record.currency_1[security_definition_at] = security_definition_value; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> security_definition_record.currency_2[security_definition_at] = security_definition_value; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_record.rate_precision = security_definition_value;
  security_definition_record.left_dps = security_definition_value;
  security_definition_record.right_dps = security_definition_value;
  security_definition_record.cls = security_definition_value;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> security_definition_record.book_depth_price_threshold[security_definition_at] = security_definition_value; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  fill_snapshot_conflation_interval(security_definition_record.snapshot_conflati_b6iuy3, security_definition_value);
  fill_inc_refresh_conflation_interval(security_definition_record.inc_refresh_confl_ef6wt9, security_definition_value);
  fill_trades_feed_conflation_interval(security_definition_record.trades_feed_confl_2lxutl, security_definition_value);
  fill_security_definition_conflation_interval(security_definition_record.security_definiti_znxa77, security_definition_value);
  security_definition_record.depth_of_book = security_definition_value;
  skip
}

/* each byte of Security Definition set to where it lies, so a field read out of place says so */
inline ramp_security_definition(security_definition_record, security_definition_base) {
  security_definition_record.security_update_action = (security_definition_base + 0 + 1) % 256;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> security_definition_record.last_update_time[security_definition_at] = (security_definition_base + 1 + security_definition_at + 1) % 256; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 16 -> security_definition_record.symbol[security_definition_at] = (security_definition_base + 9 + security_definition_at + 1) % 256; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 4 -> security_definition_record.security_id[security_definition_at] = (security_definition_base + 25 + security_definition_at + 1) % 256; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_record.security_id_source = (security_definition_base + 29 + 1) % 256;
  security_definition_record.security_type = (security_definition_base + 30 + 1) % 256;
  ramp_settl_date(security_definition_record.settl_date, security_definition_base + 31);
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> security_definition_record.currency_1[security_definition_at] = (security_definition_base + 35 + security_definition_at + 1) % 256; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> security_definition_record.currency_2[security_definition_at] = (security_definition_base + 38 + security_definition_at + 1) % 256; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_record.rate_precision = (security_definition_base + 41 + 1) % 256;
  security_definition_record.left_dps = (security_definition_base + 42 + 1) % 256;
  security_definition_record.right_dps = (security_definition_base + 43 + 1) % 256;
  security_definition_record.cls = (security_definition_base + 44 + 1) % 256;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> security_definition_record.book_depth_price_threshold[security_definition_at] = (security_definition_base + 45 + security_definition_at + 1) % 256; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  ramp_snapshot_conflation_interval(security_definition_record.snapshot_conflati_b6iuy3, security_definition_base + 53);
  ramp_inc_refresh_conflation_interval(security_definition_record.inc_refresh_confl_ef6wt9, security_definition_base + 58);
  ramp_trades_feed_conflation_interval(security_definition_record.trades_feed_confl_2lxutl, security_definition_base + 63);
  ramp_security_definition_conflation_interval(security_definition_record.security_definiti_znxa77, security_definition_base + 68);
  security_definition_record.depth_of_book = (security_definition_base + 73 + 1) % 256;
  skip
}

/* Security Definition to the wire, 74 bytes from where the cursor stands */
inline encode_security_definition(security_definition_record) {
  wire[at] = security_definition_record.security_update_action; at = at + 1;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> wire[at] = security_definition_record.last_update_time[security_definition_at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 16 -> wire[at] = security_definition_record.symbol[security_definition_at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 4 -> wire[at] = security_definition_record.security_id[security_definition_at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  wire[at] = security_definition_record.security_id_source; at = at + 1;
  wire[at] = security_definition_record.security_type; at = at + 1;
  encode_settl_date(security_definition_record.settl_date);
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> wire[at] = security_definition_record.currency_1[security_definition_at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> wire[at] = security_definition_record.currency_2[security_definition_at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  wire[at] = security_definition_record.rate_precision; at = at + 1;
  wire[at] = security_definition_record.left_dps; at = at + 1;
  wire[at] = security_definition_record.right_dps; at = at + 1;
  wire[at] = security_definition_record.cls; at = at + 1;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> wire[at] = security_definition_record.book_depth_price_threshold[security_definition_at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  encode_snapshot_conflation_interval(security_definition_record.snapshot_conflati_b6iuy3);
  encode_inc_refresh_conflation_interval(security_definition_record.inc_refresh_confl_ef6wt9);
  encode_trades_feed_conflation_interval(security_definition_record.trades_feed_confl_2lxutl);
  encode_security_definition_conflation_interval(security_definition_record.security_definiti_znxa77);
  wire[at] = security_definition_record.depth_of_book; at = at + 1;
  skip
}

/* Security Definition off the wire, 74 bytes from where the cursor stands */
inline decode_security_definition(security_definition_record) {
  security_definition_record.security_update_action = wire[at]; at = at + 1;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> security_definition_record.last_update_time[security_definition_at] = wire[at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 16 -> security_definition_record.symbol[security_definition_at] = wire[at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 4 -> security_definition_record.security_id[security_definition_at] = wire[at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_record.security_id_source = wire[at]; at = at + 1;
  security_definition_record.security_type = wire[at]; at = at + 1;
  decode_settl_date(security_definition_record.settl_date);
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> security_definition_record.currency_1[security_definition_at] = wire[at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> security_definition_record.currency_2[security_definition_at] = wire[at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_record.rate_precision = wire[at]; at = at + 1;
  security_definition_record.left_dps = wire[at]; at = at + 1;
  security_definition_record.right_dps = wire[at]; at = at + 1;
  security_definition_record.cls = wire[at]; at = at + 1;
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> security_definition_record.book_depth_price_threshold[security_definition_at] = wire[at]; at = at + 1; security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  decode_snapshot_conflation_interval(security_definition_record.snapshot_conflati_b6iuy3);
  decode_inc_refresh_conflation_interval(security_definition_record.inc_refresh_confl_ef6wt9);
  decode_trades_feed_conflation_interval(security_definition_record.trades_feed_confl_2lxutl);
  decode_security_definition_conflation_interval(security_definition_record.security_definiti_znxa77);
  security_definition_record.depth_of_book = wire[at]; at = at + 1;
  skip
}

/* what was read of Security Definition is what was written, byte for byte */
inline equal_security_definition(security_definition_read, security_definition_written) {
  assert(security_definition_read.security_update_action == security_definition_written.security_update_action);
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> assert(security_definition_read.last_update_time[security_definition_at] == security_definition_written.last_update_time[security_definition_at]); security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 16 -> assert(security_definition_read.symbol[security_definition_at] == security_definition_written.symbol[security_definition_at]); security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 4 -> assert(security_definition_read.security_id[security_definition_at] == security_definition_written.security_id[security_definition_at]); security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  assert(security_definition_read.security_id_source == security_definition_written.security_id_source);
  assert(security_definition_read.security_type == security_definition_written.security_type);
  equal_settl_date(security_definition_read.settl_date, security_definition_written.settl_date);
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> assert(security_definition_read.currency_1[security_definition_at] == security_definition_written.currency_1[security_definition_at]); security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  security_definition_at = 0;
  do
  :: security_definition_at < 3 -> assert(security_definition_read.currency_2[security_definition_at] == security_definition_written.currency_2[security_definition_at]); security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  assert(security_definition_read.rate_precision == security_definition_written.rate_precision);
  assert(security_definition_read.left_dps == security_definition_written.left_dps);
  assert(security_definition_read.right_dps == security_definition_written.right_dps);
  assert(security_definition_read.cls == security_definition_written.cls);
  security_definition_at = 0;
  do
  :: security_definition_at < 8 -> assert(security_definition_read.book_depth_price_threshold[security_definition_at] == security_definition_written.book_depth_price_threshold[security_definition_at]); security_definition_at = security_definition_at + 1
  :: else -> break
  od;
  equal_snapshot_conflation_interval(security_definition_read.snapshot_conflati_b6iuy3, security_definition_written.snapshot_conflati_b6iuy3);
  equal_inc_refresh_conflation_interval(security_definition_read.inc_refresh_confl_ef6wt9, security_definition_written.inc_refresh_confl_ef6wt9);
  equal_trades_feed_conflation_interval(security_definition_read.trades_feed_confl_2lxutl, security_definition_written.trades_feed_confl_2lxutl);
  equal_security_definition_conflation_interval(security_definition_read.security_definiti_znxa77, security_definition_written.security_definiti_znxa77);
  assert(security_definition_read.depth_of_book == security_definition_written.depth_of_book);
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Binary Packet Header: encoded, read back, and compared */
proctype check_binary_packet_header() {
  BinaryPacketHeader binary_packet_header_sent;
  BinaryPacketHeader binary_packet_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_binary_packet_header(binary_packet_header_sent, 0)
  :: pattern == 1 -> fill_binary_packet_header(binary_packet_header_sent, 32)
  :: pattern == 2 -> fill_binary_packet_header(binary_packet_header_sent, 255)
  :: else -> ramp_binary_packet_header(binary_packet_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_binary_packet_header(binary_packet_header_sent);
    assert(at == 20);
    at = 0;
    decode_binary_packet_header(binary_packet_header_got);
    assert(at == 20);
    equal_binary_packet_header(binary_packet_header_got, binary_packet_header_sent)
  }
}

/* Sbe Header: encoded, read back, and compared */
proctype check_sbe_header() {
  SbeHeader sbe_header_sent;
  SbeHeader sbe_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_sbe_header(sbe_header_sent, 0)
  :: pattern == 1 -> fill_sbe_header(sbe_header_sent, 32)
  :: pattern == 2 -> fill_sbe_header(sbe_header_sent, 255)
  :: else -> ramp_sbe_header(sbe_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_sbe_header(sbe_header_sent);
    assert(at == 8);
    at = 0;
    decode_sbe_header(sbe_header_got);
    assert(at == 8);
    equal_sbe_header(sbe_header_got, sbe_header_sent)
  }
}

/* Group Size: encoded, read back, and compared */
proctype check_group_size() {
  GroupSize group_size_sent;
  GroupSize group_size_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_group_size(group_size_sent, 0)
  :: pattern == 1 -> fill_group_size(group_size_sent, 32)
  :: pattern == 2 -> fill_group_size(group_size_sent, 255)
  :: else -> ramp_group_size(group_size_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_group_size(group_size_sent);
    assert(at == 4);
    at = 0;
    decode_group_size(group_size_got);
    assert(at == 4);
    equal_group_size(group_size_got, group_size_sent)
  }
}

/* Trade Date: encoded, read back, and compared */
proctype check_trade_date() {
  TradeDate trade_date_sent;
  TradeDate trade_date_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_trade_date(trade_date_sent, 0)
  :: pattern == 1 -> fill_trade_date(trade_date_sent, 32)
  :: pattern == 2 -> fill_trade_date(trade_date_sent, 255)
  :: else -> ramp_trade_date(trade_date_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_trade_date(trade_date_sent);
    assert(at == 4);
    at = 0;
    decode_trade_date(trade_date_got);
    assert(at == 4);
    equal_trade_date(trade_date_got, trade_date_sent)
  }
}

/* Settl Date: encoded, read back, and compared */
proctype check_settl_date() {
  SettlDate settl_date_sent;
  SettlDate settl_date_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_settl_date(settl_date_sent, 0)
  :: pattern == 1 -> fill_settl_date(settl_date_sent, 32)
  :: pattern == 2 -> fill_settl_date(settl_date_sent, 255)
  :: else -> ramp_settl_date(settl_date_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_settl_date(settl_date_sent);
    assert(at == 4);
    at = 0;
    decode_settl_date(settl_date_got);
    assert(at == 4);
    equal_settl_date(settl_date_got, settl_date_sent)
  }
}

/* Snapshot Conflation Interval: encoded, read back, and compared */
proctype check_snapshot_conflation_interval() {
  SnapshotConflationInterval snapshot_conflation_interval_sent;
  SnapshotConflationInterval snapshot_conflation_interval_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_snapshot_conflation_interval(snapshot_conflation_interval_sent, 0)
  :: pattern == 1 -> fill_snapshot_conflation_interval(snapshot_conflation_interval_sent, 32)
  :: pattern == 2 -> fill_snapshot_conflation_interval(snapshot_conflation_interval_sent, 255)
  :: else -> ramp_snapshot_conflation_interval(snapshot_conflation_interval_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_snapshot_conflation_interval(snapshot_conflation_interval_sent);
    assert(at == 5);
    at = 0;
    decode_snapshot_conflation_interval(snapshot_conflation_interval_got);
    assert(at == 5);
    equal_snapshot_conflation_interval(snapshot_conflation_interval_got, snapshot_conflation_interval_sent)
  }
}

/* Inc Refresh Conflation Interval: encoded, read back, and compared */
proctype check_inc_refresh_conflation_interval() {
  IncRefreshConflationInterval inc_refresh_conflation_interval_sent;
  IncRefreshConflationInterval inc_refresh_conflation_interval_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_inc_refresh_conflation_interval(inc_refresh_conflation_interval_sent, 0)
  :: pattern == 1 -> fill_inc_refresh_conflation_interval(inc_refresh_conflation_interval_sent, 32)
  :: pattern == 2 -> fill_inc_refresh_conflation_interval(inc_refresh_conflation_interval_sent, 255)
  :: else -> ramp_inc_refresh_conflation_interval(inc_refresh_conflation_interval_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_inc_refresh_conflation_interval(inc_refresh_conflation_interval_sent);
    assert(at == 5);
    at = 0;
    decode_inc_refresh_conflation_interval(inc_refresh_conflation_interval_got);
    assert(at == 5);
    equal_inc_refresh_conflation_interval(inc_refresh_conflation_interval_got, inc_refresh_conflation_interval_sent)
  }
}

/* Trades Feed Conflation Interval: encoded, read back, and compared */
proctype check_trades_feed_conflation_interval() {
  TradesFeedConflationInterval trades_feed_conflation_interval_sent;
  TradesFeedConflationInterval trades_feed_conflation_interval_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_trades_feed_conflation_interval(trades_feed_conflation_interval_sent, 0)
  :: pattern == 1 -> fill_trades_feed_conflation_interval(trades_feed_conflation_interval_sent, 32)
  :: pattern == 2 -> fill_trades_feed_conflation_interval(trades_feed_conflation_interval_sent, 255)
  :: else -> ramp_trades_feed_conflation_interval(trades_feed_conflation_interval_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_trades_feed_conflation_interval(trades_feed_conflation_interval_sent);
    assert(at == 5);
    at = 0;
    decode_trades_feed_conflation_interval(trades_feed_conflation_interval_got);
    assert(at == 5);
    equal_trades_feed_conflation_interval(trades_feed_conflation_interval_got, trades_feed_conflation_interval_sent)
  }
}

/* Security Definition Conflation Interval: encoded, read back, and compared */
proctype check_security_definition_conflation_interval() {
  SecurityDefinitionConflationInterval security_definition_conflation_interval_sent;
  SecurityDefinitionConflationInterval security_definition_conflation_interval_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_security_definition_conflation_interval(security_definition_conflation_interval_sent, 0)
  :: pattern == 1 -> fill_security_definition_conflation_interval(security_definition_conflation_interval_sent, 32)
  :: pattern == 2 -> fill_security_definition_conflation_interval(security_definition_conflation_interval_sent, 255)
  :: else -> ramp_security_definition_conflation_interval(security_definition_conflation_interval_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_security_definition_conflation_interval(security_definition_conflation_interval_sent);
    assert(at == 5);
    at = 0;
    decode_security_definition_conflation_interval(security_definition_conflation_interval_got);
    assert(at == 5);
    equal_security_definition_conflation_interval(security_definition_conflation_interval_got, security_definition_conflation_interval_sent)
  }
}

/* Security Definition: encoded, read back, and compared */
proctype check_security_definition() {
  SecurityDefinition security_definition_sent;
  SecurityDefinition security_definition_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_security_definition(security_definition_sent, 0)
  :: pattern == 1 -> fill_security_definition(security_definition_sent, 32)
  :: pattern == 2 -> fill_security_definition(security_definition_sent, 255)
  :: else -> ramp_security_definition(security_definition_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_security_definition(security_definition_sent);
    assert(at == 74);
    at = 0;
    decode_security_definition(security_definition_got);
    assert(at == 74);
    equal_security_definition(security_definition_got, security_definition_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_binary_packet_header()
  :: run check_sbe_header()
  :: run check_group_size()
  :: run check_trade_date()
  :: run check_settl_date()
  :: run check_snapshot_conflation_interval()
  :: run check_inc_refresh_conflation_interval()
  :: run check_trades_feed_conflation_interval()
  :: run check_security_definition_conflation_interval()
  :: run check_security_definition()
  fi
}
