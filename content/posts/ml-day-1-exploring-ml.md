+++
title = "Day 1: Exploring ML as an AI Engineer"
date = '2026-12-13T16:45:00+08:00'
draft = false
tags = ["AI", "Machine Learning", "ML Engineering"]
series = ["Exploring ML"]
+++

I've been calling AI models for a while now. Send a prompt, get an answer, wire it into a service. That part of AI engineering feels familiar.

But I've never really looked inside. What is a model actually doing? How does it "learn"? And why does everyone keep talking about embeddings?

So this is day 1. Learning in public again, starting from the very basics. If you're a software engineer like me, this one's for you.

## 🧠 What is ML, in one idea

In normal code, **I write the rules**.

In ML, **I give examples, and the model figures out the rules**.

Take a spam filter. The software engineer in me would write something like this:

```java
boolean isSpam(Email email) {
    return email.subject().contains("FREE")
        || email.subject().contains("WINNER")
        || email.links().size() > 10;
}
```

It works. Until spammers start writing "FR33". Then I add another rule. And another. And another.

ML flips this around. I never write the `if` statements. The data does.

### 🤖 So what happens when ML does it?

Instead of rules, I start with examples. Thousands of emails, each one already marked as spam or not spam:

| Email subject | Has "FREE" or "WINNER" | Number of links | Sender in my contacts | Spam? |
| --- | --- | --- | --- | --- |
| "FREE iPhone, click now" | Yes | 12 | No | ✅ Spam |
| "Lunch tomorrow?" | No | 0 | Yes | ❌ Not spam |
| "Your invoice for December" | No | 1 | Yes | ❌ Not spam |
| "Claim your prize today" | No | 8 | No | ✅ Spam |

The model looks at all of these and learns **how much each column matters**. Maybe "sender not in my contacts" counts a lot, and "has FREE" only counts a little. Those weights are the rules. I didn't write them. The model learned them from the examples.

In code, it ends up looking something like this:

```java
double spamScore = spamModel.predict(email); // e.g. 0.93
boolean isSpam = spamScore > 0.8;
```

Two things changed:

- **I get a score, not a yes or no.** The model says "93% sure this is spam", and I choose where to draw the line.
- **When spammers switch to "FR33", I don't add another `if`.** I give the model fresh examples and train it again.

> 💡 **What's a "feature"?** I kept seeing this word everywhere. A feature is one fact about an item, turned into something the model can read, usually a number. In the table above, "has FREE", "number of links" and "sender in my contacts" are the features. If you think in Java, features are like the fields you'd pick out of the `Email` object and hand to the model. Choosing good features is a big part of the job.

Think of training a new barista ☕. The rules way is handing them a recipe card for every drink. The ML way is letting them make a thousand drinks, tasting each one, and telling them "better" or "worse" until they get a feel for it. Nobody wrote down the rule, but they learned it.

## 🛠️ So what does an ML engineer actually do?

I expected the answer to be "train models all day". It isn't. A typical loop looks more like this:

1. **Collect and clean data.** Find it, fix it, throw away the broken bits.
2. **Turn it into features.** Shape raw data into numbers a model can use.
3. **Train a model.** The part everyone pictures.
4. **Evaluate it offline.** Check it against data it hasn't seen, using metrics.
5. **Ship it.** Put it behind an API so other services can call it.
6. **Watch it in production.** Real-world data drifts, and models quietly get worse.
7. **Test it with real users.** Run an A/B test to see if it actually helps.

Training is one step out of seven. The rest is pipelines, APIs, monitoring and experiments, which honestly sounds a lot like the engineering we already do.

The real differences are in how you think about the result:

|  | Software engineer | ML engineer |
| --- | --- | --- |
| What you write | The rules | The training setup, and the model learns the rules |
| What comes out | An exact answer | A score or a probability |
| How you test | Asserts: expected equals actual | Metrics: accuracy, precision, recall |
| What breaks it | A bug in the code | The data changing over time |
| What "done" means | Tests pass | The metric moved, ideally in an A/B test |

The one that stuck with me: **there's no `assertEquals` for "good enough"**. You measure, compare, and decide.

## 🎯 Why this matters

Once I saw ML as "learn the rules from examples", a lot of everyday tech started to make sense. The spam folder, the next video, the next song, the next show to watch. Behind most of them is the same loop: collect examples, pick features, train, measure, repeat.

---

## 🚀 Wrap-up

- **ML:** examples go in, rules come out.
- **Features:** the facts about each item that the model learns from.
- **ML engineering:** mostly engineering, with a different idea of "correct".

Next up, I want to look at how computers tell that two things are similar, and how recommendation systems use that to decide what to show you out of millions of options.

Day 1 done. Small steps, but solid foundations. 💪
