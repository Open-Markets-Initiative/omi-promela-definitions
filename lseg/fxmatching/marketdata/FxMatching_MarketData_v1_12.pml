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
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 20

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

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_binary_packet_header()
  :: run check_sbe_header()
  fi
}
