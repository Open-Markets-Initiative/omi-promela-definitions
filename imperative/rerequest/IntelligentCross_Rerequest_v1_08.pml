/*
 * Imperative Execution Intelligent Cross Udp Rerequest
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
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 20

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Rerequest Packet: 20 bytes ---------------------------------------------- */

/* Udp rerequest for missed IQX messages */
typedef RerequestPacket {
  byte market_day_identifier[9];
  byte feed_identifier;
  byte sequence[8];
  byte count[2]
};

int rerequest_packet_at;

/* every byte of Rerequest Packet set to one value */
inline fill_rerequest_packet(rerequest_packet_record, rerequest_packet_value) {
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 9 -> rerequest_packet_record.market_day_identifier[rerequest_packet_at] = rerequest_packet_value; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_record.feed_identifier = rerequest_packet_value;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 8 -> rerequest_packet_record.sequence[rerequest_packet_at] = rerequest_packet_value; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 2 -> rerequest_packet_record.count[rerequest_packet_at] = rerequest_packet_value; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Rerequest Packet set to where it lies, so a field read out of place says so */
inline ramp_rerequest_packet(rerequest_packet_record, rerequest_packet_base) {
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 9 -> rerequest_packet_record.market_day_identifier[rerequest_packet_at] = (rerequest_packet_base + 0 + rerequest_packet_at + 1) % 256; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_record.feed_identifier = (rerequest_packet_base + 9 + 1) % 256;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 8 -> rerequest_packet_record.sequence[rerequest_packet_at] = (rerequest_packet_base + 10 + rerequest_packet_at + 1) % 256; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 2 -> rerequest_packet_record.count[rerequest_packet_at] = (rerequest_packet_base + 18 + rerequest_packet_at + 1) % 256; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  skip
}

/* Rerequest Packet to the wire, 20 bytes from where the cursor stands */
inline encode_rerequest_packet(rerequest_packet_record) {
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 9 -> wire[at] = rerequest_packet_record.market_day_identifier[rerequest_packet_at]; at = at + 1; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  wire[at] = rerequest_packet_record.feed_identifier; at = at + 1;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 8 -> wire[at] = rerequest_packet_record.sequence[rerequest_packet_at]; at = at + 1; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 2 -> wire[at] = rerequest_packet_record.count[rerequest_packet_at]; at = at + 1; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  skip
}

/* Rerequest Packet off the wire, 20 bytes from where the cursor stands */
inline decode_rerequest_packet(rerequest_packet_record) {
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 9 -> rerequest_packet_record.market_day_identifier[rerequest_packet_at] = wire[at]; at = at + 1; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_record.feed_identifier = wire[at]; at = at + 1;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 8 -> rerequest_packet_record.sequence[rerequest_packet_at] = wire[at]; at = at + 1; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 2 -> rerequest_packet_record.count[rerequest_packet_at] = wire[at]; at = at + 1; rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Rerequest Packet is what was written, byte for byte */
inline equal_rerequest_packet(rerequest_packet_read, rerequest_packet_written) {
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 9 -> assert(rerequest_packet_read.market_day_identifier[rerequest_packet_at] == rerequest_packet_written.market_day_identifier[rerequest_packet_at]); rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  assert(rerequest_packet_read.feed_identifier == rerequest_packet_written.feed_identifier);
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 8 -> assert(rerequest_packet_read.sequence[rerequest_packet_at] == rerequest_packet_written.sequence[rerequest_packet_at]); rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  rerequest_packet_at = 0;
  do
  :: rerequest_packet_at < 2 -> assert(rerequest_packet_read.count[rerequest_packet_at] == rerequest_packet_written.count[rerequest_packet_at]); rerequest_packet_at = rerequest_packet_at + 1
  :: else -> break
  od;
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Rerequest Packet: encoded, read back, and compared */
proctype check_rerequest_packet() {
  RerequestPacket rerequest_packet_sent;
  RerequestPacket rerequest_packet_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_rerequest_packet(rerequest_packet_sent, 0)
  :: pattern == 1 -> fill_rerequest_packet(rerequest_packet_sent, 32)
  :: pattern == 2 -> fill_rerequest_packet(rerequest_packet_sent, 255)
  :: else -> ramp_rerequest_packet(rerequest_packet_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_rerequest_packet(rerequest_packet_sent);
    assert(at == 20);
    at = 0;
    decode_rerequest_packet(rerequest_packet_got);
    assert(at == 20);
    equal_rerequest_packet(rerequest_packet_got, rerequest_packet_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_rerequest_packet()
  fi
}
