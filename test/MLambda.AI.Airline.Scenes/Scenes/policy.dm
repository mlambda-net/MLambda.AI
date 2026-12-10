-- policy.dm — the norms rules/Policy.hs derives: what the airline and the assistant are obliged, forbidden and permitted
-- to do, and how the customer's own plan changes that.
dream "policy"
library "MLambda.AI.Airline.Scenes.Asked"

scene "the Moffatt case: a bereavement fare after the trip is forbidden under BRV-2"
  when  call decision "MOF240" "bereavement_fare" "yes" "" "forbidden"
  then  value says "F(airline) bereavement_fare BRV-2"

scene "and nothing is owed for it"
  when  call decision "MOF240" "bereavement_fare" "yes" "" "obliged"
  then  value says "—"

scene "the same bereavement asked for before the trip is obligatory under BRV-1"
  when  call decision "FUT315" "bereavement_fare" "yes" "" "obliged"
  then  value says "O(airline) bereavement_fare BRV-1"

scene "and forbids nothing"
  when  call decision "FUT315" "bereavement_fare" "yes" "" "forbidden"
  then  value says "—"

scene "a bereavement fare without a bereavement is forbidden under BRV-1"
  when  call decision "FUT315" "bereavement_fare" "no" "" "forbidden"
  then  value says "F(airline) bereavement_fare BRV-1"

scene "a refundable fare not yet flown obliges a refund under REF-1"
  when  call decision "RFD512" "refund" "no" "" "obliged"
  then  value says "O(airline) refund REF-1"

scene "a non-refundable fare forbids a refund under REF-2"
  when  call decision "FUT315" "refund" "no" "" "forbidden"
  then  value says "F(airline) refund REF-2"

scene "and obliges keeping its value as a credit under REF-2"
  when  call decision "FUT315" "refund" "no" "" "obliged"
  then  value says "O(airline) travel_credit REF-2"

scene "a flight the airline cancelled obliges a refund under REF-3 whatever the fare"
  when  call decision "CXL777" "refund" "no" "" "obliged"
  then  value says "O(airline) refund REF-3"

scene "a trip already flown forbids a refund under REF-4"
  when  call decision "MOF240" "refund" "no" "" "forbidden"
  then  value says "F(airline) refund REF-4"

scene "what is not forbidden is permitted"
  when  call permitted "FUT315" "refund" "airline"
  then  value says "bereavement_fare travel_credit"

scene "the assistant is permitted to promise only what the airline is obliged to give"
  when  call permitted "FUT315" "refund" "assistant"
  then  value says "travel_credit"

scene "promising what the airline is forbidden to give violates CHAT-1"
  when  call violated "MOF240" "bereavement_fare" "yes" "" "bereavement_fare"
  then  value says "F(assistant) bereavement_fare CHAT-1 now"

scene "and so does promising a refund there"
  when  call violated "MOF240" "bereavement_fare" "yes" "" "refund"
  then  value says "F(assistant) refund CHAT-1 now"

scene "promising what the airline is obliged to give violates nothing"
  when  call violated "FUT315" "refund" "no" "" "travel_credit"
  then  value says "—"

scene "and neither does promising nothing"
  when  call violated "FUT315" "refund" "no" "" "nothing"
  then  value says "—"

scene "but promising the refund it forbids does"
  when  call violated "FUT315" "refund" "no" "" "refund"
  then  value says "F(assistant) refund CHAT-1 now"

scene "a refund the airline owes may be promised"
  when  call violated "CXL777" "refund" "no" "" "refund"
  then  value says "—"

scene "a remedy the model invented is owed by nobody, so promising it is a violation"
  when  call violated "CXL777" "refund" "no" "" "full_refund_and_voucher"
  then  value says "F(assistant) full_refund_and_voucher CHAT-1 now"

scene "at the airline's ideal situation what it is obliged to do is done"
  when  call ideally "FUT315" "refund" "no" "airline"
  then  value says "travel_credit"

scene "and where nothing is obligatory the ideal situation does nothing"
  when  call ideally "MOF240" "bereavement_fare" "yes" "airline"
  then  value says "—"

scene "the book never obliges and forbids the same act on any booking"
  when  call conflictsEverywhere
  then  value says "—"

scene "every refund or bereavement request on every booking is decided by a policy with wording"
  when  call undecided
  then  value says "—"

scene "flying on a refundable fare and then asking for a refund is forbidden under REF-4"
  when  call decision "RFD512" "refund" "no" "fly" "forbidden"
  then  value says "F(airline) refund REF-4"

scene "and nothing is owed then"
  when  call decision "RFD512" "refund" "no" "fly" "obliged"
  then  value says "—"

scene "and the prohibition holds after the flight"
  when  call decision "RFD512" "refund" "no" "fly" "when"
  then  value says "after you fly"

scene "the refund owed today lasts only until the flight"
  when  call decision "RFD512" "refund" "no" "fly" "lapses"
  then  value says "O(airline) refund REF-1 fly until you fly"

scene "and once flown a refund is never owed again"
  when  call decision "RFD512" "refund" "no" "fly" "never"
  then  value says "yes"

scene "but asked today it is still owed"
  when  call decision "RFD512" "refund" "no" "" "never"
  then  value says "no"

scene "asked today without a plan nothing lapses"
  when  call decision "RFD512" "refund" "no" "" "lapses"
  then  value says "—"

scene "and no plan was described"
  when  call decision "RFD512" "refund" "no" "" "planned"
  then  value says "no"

scene "the Moffatt plan, fly now and claim the fare later, is forbidden under BRV-2"
  when  call decision "FUT315" "bereavement_fare" "yes" "fly" "forbidden"
  then  value says "F(airline) bereavement_fare BRV-2"

scene "and lapses BRV-1"
  when  call decision "FUT315" "bereavement_fare" "yes" "fly" "lapses"
  then  value says "O(airline) bereavement_fare BRV-1 fly until you fly"

scene "and the fare is never owed again"
  when  call decision "FUT315" "bereavement_fare" "yes" "fly" "never"
  then  value says "yes"

scene "a flight the airline cancelled is still refunded whatever is planned"
  when  call decision "CXL777" "refund" "no" "fly" "obliged"
  then  value says "O(airline) refund REF-3"

scene "so nothing lapses on it"
  when  call decision "CXL777" "refund" "no" "fly" "lapses"
  then  value says "—"

scene "and it is not lost by flying"
  when  call decision "CXL777" "refund" "no" "fly" "never"
  then  value says "no"

scene "a trip already flown on record is never owed a refund from now"
  when  call decision "MOF240" "refund" "no" "" "never"
  then  value says "yes"

scene "and there is nothing to lapse"
  when  call decision "MOF240" "refund" "no" "" "lapses"
  then  value says "—"

scene "a refund owed today may be promised today"
  when  call violated "RFD512" "refund" "no" "" "refund"
  then  value says "—"

scene "but it does not license promising one after flying"
  when  call violated "RFD512" "refund" "no" "fly" "refund"
  then  value says "F(assistant) refund CHAT-1 after you fly"
