# Entry plan: Twilio Voice AI Hackathon

Status: proposal, checked 22 December 2026. Nothing has been registered, built or submitted.

**Recommendation:** enter Track 1 with option A, a phone line for reporting water and power faults.
Start on 4 January and submit on 24 January, a day early.

**Before registering:** read the [official rules](https://twilio.devpost.com/rules) in a browser.
Devpost blocked automated reading, so this snapshot comes from search excerpts of the official pages
and from third-party summaries. The full rules have not been read.

## Rules snapshot

Source: **O** = excerpt of the official pages, **T** = Twilio docs, **S** = third-party summary only.

| Item | Rule | Source |
|---|---|---|
| Submission period | 1 Dec 2026, 9:00 PT to 25 Jan 2027, 17:00 PT. **Closes 26 Jan, 03:00 in South Africa** | O |
| Judging and results | Judging 4–16 Feb. Winners 19 Feb, 14:00 PT; they must claim within 10 business days | O |
| Required technology | At least one of Conversation Relay, Agent Connect, Media Streams or Elastic SIP Trunking, with an AI model behind it | O |
| Language model | Your choice. Starter kits cover OpenAI, Anthropic and Google Gemini | O, S |
| Track 1: Voice AI Agent | An agent or hotline that does real work, connected to a Twilio number | O |
| Track 2: Voice-First NPC | A character that reacts to what the caller says | O |
| Prizes | $30,000 cash. Each track: $7,500 and $3,000. Six honourable mentions of $1,500 | O |
| Prizes per project | At most one | S |
| New or existing work | New, or significantly changed after the start date with the changes explained | O |
| Prior support | The project can't come from work funded or given preferential support by Twilio or Devpost | O |
| Ownership | Original work, solely owned by the entrant | O |
| Licence to Twilio | Worldwide, perpetual, non-exclusive use of the video, text and similar materials for promotion | S |
| Number of entries | More than one allowed if substantially different | O |
| Language | English, or with an English translation | O |

**Submission items (O)**

- Working agent, with a phone number judges can call or a trigger for an outbound call
- Text description of features, purpose and use of Twilio
- Public GitHub, GitLab or Bitbucket repo with an open-source licence visible at the top of its page
- Public YouTube video under 3 minutes, with no third-party trademarks or unlicensed music.
  The event page suggests showing a live call in the first 10–15 seconds
- Free access for judges until judging ends
- Optional architecture diagram

**Judging.** First a pass/fail check on theme and required technology, then equally weighted criteria:

| Criterion | What to show | Source |
|---|---|---|
| Technological implementation | Real-time speech, interruptions, low latency, good use of Twilio | O |
| Design | A natural call, with turn-taking and error handling | O |
| Potential impact | A real problem for a specific group | O |
| Innovation | More than an ordinary support bot | O |
| Presentation | A complete, real call on video | S |

Judges may score from the video and text without calling (S), so the video has to stand alone.

## Costs and Twilio access

- **The free trial isn't enough.** It lasts 30 days with 75 voice minutes (T) and excludes
  Conversation Relay (O, S). A paid account is needed.
- **Promo code (O):** one $25 code per registered entrant, while supplies last. Requests close 22 Jan,
  12:00 PT (22:00 in South Africa) and take 3 business days. **None are fulfilled from 23 Dec to
  4 Jan.** Codes expire when submissions close, so assume judging calls are at our own cost.
- **Rates (T):** Conversation Relay costs $0.07 a minute. Receiving a call adds $0.0085 on a US local
  number or $0.0107 on a South African one. That's about $0.08 a minute, so $25 covers roughly 300
  minutes before number rental ($1.15 or $1.50 a month), the language model, hosting and tax.
- **Number choice:** a South African local number needs proof of identity and of a local address (T).
  A US number is probably simpler for judges; confirm its requirements in the Twilio console.

## Eligibility: South African professional

**Likely eligible.** Entry is open to individuals over the age of majority (18 in South Africa), teams,
and existing organisations. The named exclusions are Brazil, Quebec, Russia, Crimea, Cuba, Iran and
North Korea, plus places under comprehensive US sanctions. South Africa isn't among them.

The entrant still needs to confirm:

- [ ] The full rules contain no other exclusion that applies
- [ ] They, their family and household have no Twilio or Devpost employment, and no judge is their employer
- [ ] Their employment contract allows outside projects and doesn't give the employer ownership.
      Get written permission if it's unclear, because the entry must be solely owned
- [ ] No employer time, equipment, accounts, code or data will be used
- [ ] Whether to enter as an individual or an organisation. An organisation must already exist and
      appoint an authorised representative. An individual is simpler
- [ ] They accept publishing the code under an open-source licence

If it wins, a non-US entrant fills in a W-8BEN and US tax may be withheld (S). Ask a tax practitioner
about South African tax on the prize. This section is a reading of the rules, not legal advice.

## Idea options

All three are new code with invented data, and none needs a private product, dataset or customer.

| | A. Fault line | B. Scam-call sparring partner | C. The lighthouse keeper |
|---|---|---|---|
| Track | 1 | 2 | 2 |
| For | Residents reporting water or power faults without data or an app | People who want to practise refusing a phone scam | Anyone who enjoys a short audio mystery |
| The call | Takes the fault and location, matches known outages, reads the details back, gives a reference | A fictional scammer applies pressure, adapts, then steps out of character and explains the tricks used | A keeper in a storm needs the caller's help; choices and tone change the ending |
| Best moment | Caller interrupts to correct the street, and only that detail changes | Caller pushes back, and the character changes tactics | Caller talks over the keeper, who reacts to it |
| Main risk | Can look like a normal hotline | Must never collect real details or teach scamming | Lower practical impact |
| Build size | Small | Small to medium | Medium: the writing carries it |

**Why A:** it does real work, suits people on basic phones, and its success is easy to check: the saved
report is right or it isn't. To stand out, show duplicate matching and mid-sentence corrections.
B is the best alternative and arguably more original.

**Scope for A**

- In: one fictional municipality, two fault types, about 10 invented streets, a small database, and a
  simple page showing reports as they arrive
- Out: real municipalities, real reports, payments, accounts, extra languages, outbound calls
- Safety: say at the start that it's an AI demo and that reports go nowhere. For danger to life, tell
  the caller to hang up and call their local emergency number. Store no audio or caller numbers

## Build checklist

### 1. Decide (by 4 January)

- [ ] Rules read in full, and this snapshot corrected
- [ ] Eligibility boxes above confirmed
- [ ] Idea and spending limit agreed
- [ ] **Entrant's go-ahead** to register, open the paid Twilio account and create the entry repo

### 2. Set up (4–6 January)

- [ ] Register on Devpost, then request the promo code straight away
- [ ] Copy `template/` to a new repo, following this repo's README
- [ ] Copy the confirmed rules into `docs/SUBMISSION.md`
- [ ] Create `.private-terms`, choose a licence, and turn on Twilio and model spending limits
- [ ] Accept Twilio's AI features addendum in the console; Conversation Relay needs it

### 3. Prove the call works (7–9 January)

- [ ] Try Agent Connect first; the organisers recommend it (S). If it isn't working within a day, use
      Conversation Relay directly
- [ ] One real call holds a conversation, and the caller can interrupt
- [ ] Measure the delay between the caller finishing and the reply starting
- [ ] **Stop or continue:** if calls aren't reliable by 9 January, cut scope or withdraw

### 4. Build (10–17 January)

- [ ] Report flow: fault, location, read-back, correction, save, reference number
- [ ] Duplicate matching against known outages
- [ ] Handling for silence, unclear speech, off-topic requests, model errors and danger to life
- [ ] Twilio request signatures checked, and call length and daily calls capped
- [ ] Tests for the report logic, plus 10 scripted calls scored for correct details

### 5. Package (18–23 January)

- [ ] `README.md` and architecture diagram
- [ ] `docs/DEMO_SCRIPT.md`: move the live call into the first 15 seconds
- [ ] `docs/VIDEO_CHECKLIST.md`: record a real call, under 3 minutes, no third-party logos
- [ ] `docs/SUBMISSION.md`: use the measured delay and scripted-call results
- [ ] `docs/RELEASE_CHECKLIST.md`, including `scripts/check-public.sh`

### 6. Submit and keep running

- [ ] **Entrant's go-ahead**, then submit on 24 January
- [ ] Number, hosting and model credit funded until at least 16 February
- [ ] Test call each day from 4 to 16 February
- [ ] Watch email from 19 February; a prize must be claimed within 10 business days
- [ ] Afterwards, release the number and revoke the keys

## Sources

- Official: [event page](https://twilio.devpost.com/), [rules](https://twilio.devpost.com/rules),
  [dates](https://twilio.devpost.com/details/dates) (read as search excerpts)
- Twilio: [trial limits](https://www.twilio.com/docs/usage/trials),
  [Conversation Relay setup](https://www.twilio.com/docs/voice/conversationrelay/onboarding),
  [Agent Connect](https://www.twilio.com/docs/conversations/agent-connect),
  [Conversation Relay price](https://www.twilio.com/en-us/products/conversational-ai/pricing),
  [South African](https://www.twilio.com/en-us/voice/pricing/za) and
  [US](https://www.twilio.com/en-us/voice/pricing/us) call prices,
  [South African number rules](https://www.twilio.com/en-us/guidelines/za/regulatory)
- Third-party: [AI Contest](https://aicontest.info/contest/twilio-voice-ai-hackathon/),
  [Parsec AI Labs](https://parsecailabs.com/en/blog/twilio-voice-ai-hackathon-2027/),
  [IITian Vibes](https://iitianvibes.com/blog/deadline-desk/twilio-voice-ai-hackathon-2027/)
