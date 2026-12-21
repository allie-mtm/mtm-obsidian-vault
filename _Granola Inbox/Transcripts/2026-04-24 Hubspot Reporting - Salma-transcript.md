---
granola_id: 133e7499-d9d7-45c6-bfbc-3a04c7a06359
title: Hubspot Reporting - Salma - Transcript
type: transcript
created: 2026-04-24T14:00:22.464Z
updated: 2026-06-02T13:49:56.923Z
attendees:
  - bob@mtmbuilt.com
  - bryan@mtmbuilt.com
  - brian.a@mtmbuilt.com
  - eduardo@mtmbuilt.com
note: "[[02 - Areas/Business Units/Sales/Meetings/Sales Weekly - All Team/2026-04-24 ACTION Update HubSpot.md]]"
---

# Transcript for: Hubspot Reporting - Salma

### You (2026-04-24T14:00:26.856Z)

How are you?

### Guest (2026-04-24T14:00:30.696Z)

Oh, God, I was on mute. How are you?

### You (2026-04-24T14:00:36.456Z)

I'm good. It's been so busy. I know we have had a chance to connect too much. But I didn't want to be like wasting your time either.

### Guest (2026-04-24T14:00:46.536Z)

No, that's okay.

### You (2026-04-24T14:00:48.696Z)

And how have you been?

### Guest (2026-04-24T14:00:50.696Z)

Good. Thank you. Been busy with a few projects.

### You (2026-04-24T14:00:55.736Z)

Sorry, what was that?

### Guest (2026-04-24T14:00:56.136Z)

That's always good. Yeah. I was saying I've been busy with a few projects, so that's. That's always good.

### You (2026-04-24T14:01:01.976Z)

Oh, good, good. Good. Nice. Let's see here. I went over. Where's my notes? So the things that I have is to go over that leave assignment flow. There was a few things we wanted to discuss. So if we wanted to start there. And then I also wanted to talk to you about. I don't want to do any action on the jot form yet because I need to confirm that we want to integrate it into HubSpot, but I want to just. Kind of confirm that. That shouldn't be an issue. And like kind of talk through how that would be. So let's start with the lead assignment workflow if you want to walk through that.

### Guest (2026-04-24T14:01:56.136Z)

Yes. Sure. That sounds good. So I'll go ahead and share my screen. So for the lead assignment workflow, so we have the trigger, which is the form submissions. And this is the list of the forms that you've confirmed with me. It's just for the. For the new trailers. Kevin has or can has a separate. Has a separate workflow that can. That I can walk you through as well.

### You (2026-04-24T14:02:31.896Z)

Hey, sorry. No, he's giving me permission to do this. But. I learned a couple things. And I. Kind of thank. Ed for. My mistakes that I. Ve been caught in right. Okay. Okay. Yep. Sorry. Okay, anyway, I'm back.

### Guest (2026-04-24T14:02:54.936Z)

And then we have the branching, which depends on the different territories. I think that you made also a few adjustments and corrected if you stating here. But this is so far, like, this is all. This is all gonna do. It's gonna handle the lead assignment. Now, the question that you or the point that you mentioned, which is very valid, and we need to think through it as well, is the reconversions. So if someone submits a form. They're, for example, in Eduardo's territory, they Eduardo is going to be the. It's going to be set as the contact owner, and then he's gonna get a task created for him to follow up with the lead. Now, if that same contact submits a second form or like a third form, we need. We have, like, two different paths. Like, first, I think first path is like. Like, initially, the contact was assigned to Eduardo, but you decided that it's going to be assigned to a different person and you change that manually.

### You (2026-04-24T14:04:10.616Z)

Okay.

### Guest (2026-04-24T14:04:11.256Z)

So.

### You (2026-04-24T14:04:12.856Z)

Because there's a, there's a few scenarios that that can come into play. Like. If. The contact is a new trailer lead and it has a contact owner from the new trailer salesman, sometimes nothing will happen that first. Touch point when they come in. Like, you know, maybe they're not ready to purchase or maybe the salesman never got a hold of them. Sometimes they do get a hold of them. So maybe a couple months later or even a week later, they submit another form. But then I'll also have it where maybe they don't, maybe they submit a form on rentals or used. So then it kind of even shifts pipeline. And then I also have that in the reverse where sometimes where they come in under used or rentals first and they have ken. As the primary contact owner. But then if they submit a form later and this time inquiring about a new trailer, then we have to kind of like change the priority of the contact owner because then we want the new trailer sale person to be primary contact owner and then can change to secondary contact owner. So yeah, there's a few couple scenarios that and if we can't, I don't know if we can't like. If we also want. To. I don't know the best way to go about it because like. I don't want to like over complicate a workflow, but I don't want to keep it too simple to where that I'm constantly having to go back in and fix it because it's changing ownership. And then it's causing confusion with the team. So this is where I'm going to need a lead on you.

### Guest (2026-04-24T14:06:00.296Z)

Yes, that actually makes sense. And that's valid. So what I'm thinking we could do, like, we could. So if we go to. Okay, if I go to the rental one. I think that's handled. Pretty well for the rental. I'm thinking, like, we need to apply, like, this logic as well on the. On the new. On the new trailers. Because basically what we have for the rental is what you've described. If there is an existing owner. Then can it be set as the secondary owner? But if there isn't any contact on there, he's going to be set as the, like, primary contact owner. And I think we, we, this is what we need to incorporate to the new trailer workflow as well, where if. If the, there is an existing contact owner. And it's scan. Then that's where it's going to switch to. Would that make sense?

### You (2026-04-24T14:07:39.256Z)

Yeah. So Ken should only be primary contact owners for used or rental. Only or they haven't inquired about anything else. But then if. That turns into a new inquiry, then he should be secondary. So new trailer sales will, the new trailer salesman will always have the highest priority. So no matter what like. If a contact comes in and it's somewhere in their journey has inquired about new than the new trailer salesman should be in primary. Until that point, if they're inquiring about used or rentals, it should be ken as primary. Unless. They've some point in their journey have inquired about new, then he should be secondary and then the new trailer sales reps should be in the primary. And we're going to, and then just to forewarn you, when we move into the four degree pipeline, which we'll do that project after this, we're going to run into some similar situations because I have jill and then I have one of our nuke sales trailer guys involved. And then I also have parts somewhat involved with that pipeline. So whatever we kind of like work through and test and it works out, we'll then need to kind of incorporate that same logic for the future ones.

### Guest (2026-04-24T14:09:12.216Z)

Okay, that's, that's clear. So for renter versus new, this is clear. So either the, there's only a request about rental. So can's gonna, can stay as the contact owner if they submit a request for a new trailer, then can't get a move to second owner. And the straps cannot be the primary contact owner. So that's a logic I can add to the, to this workflow. Now, the other one I want to confirm is if what's gonna happen if originally the contact owner was set to Eduardo.

### You (2026-04-24T14:09:42.296Z)

Okay.

### Guest (2026-04-24T14:09:53.096Z)

You changed it manually to Bob, for example, or another sales rep. If the contact submits a second form, do you want Bob to stay as the contact owner or do you want this? Do you want the ownership to changed bid to change based on the assignment that we have here?

### You (2026-04-24T14:10:14.856Z)

So. Really, I think. We should, if it gets manually changed. I think we should allow that to remain. The sales reps. For the most part aren't going to be changing. Their contact owner. The two that would probably get changed would be Bryan and Eduardo just because they currently share one state. And that's why I removed Illinois from this flow because I'm going to manually do that. What this situation. I kind of want to, I kind of want it as a safety that if it's manually changed for whatever reason that it stays that way? Or is there a way that we can. Say if somebody accidentally manually changed a contact, is there a way that whatever a manual change, it can create a log that I can review? Is that even possible?

### Guest (2026-04-24T14:11:18.776Z)

Possible now? It's gonna be.

### You (2026-04-24T14:11:22.536Z)

Sorry if I'm complicating this further.

### Guest (2026-04-24T14:11:26.136Z)

No, you're not. So there's actually the count, the history of the property that you can check.

### You (2026-04-24T14:11:33.256Z)

Yeah. Okay. That's just going to be something like I'll have to know. I was kind of.

### Guest (2026-04-24T14:11:35.176Z)

Is that.

### You (2026-04-24T14:11:39.416Z)

Because one thing I would like to pay attention to is if. Brian and Eduardo are switching contacts because we've had a little bit of issues with that before because they do have some territory overlap. So I would almost, even if it's maybe just an alert to my email, like. If it's, if another salesman, not me, if I manually change it, I did it for a reason. But if another salesperson changed ownership, I want to know that. If it's just a notification or an email or something to me because then I can go in and double check to make sure for one. It wasn't an accident. To figure out what is going on, why they're switching things around. And three, I can then send it to Brian Anderson, the sales director if needed. Like, hey, I don't know what's going on here, but these guys are swapping contacts. So I think that would be just a good like safety for me. Just some type of notification that if another person manually changes the assignment.

### Guest (2026-04-24T14:12:52.376Z)

Yes. Yeah, we can do the notification and what we can do also. And this is something I've implemented specifically for, like, the deals close date. Like some clients don't want their reps to keep changing and pushing the close date. So what I would do here is I create, like, a previous, for example, contact owner or original contact owner property. That basically gets updated automatically. Like, for example, if it was Eduardo, then now it's Brian, then Brian is the contact owner and Eduardo is the original contact owner. And this is mostly useful if you need to look at less like you need to open the list of all the changes that happened within the week. That need to store the information somewhere. But if you think that you're going to be handling those situations as you're receiving the emails, then the emails are going to be enough. Like the notifications.

### You (2026-04-24T14:13:51.176Z)

Yeah, I think let's just start with the email notification. And then if I find that they're doing this way often than I thought. Then let's do what we can change it to like the list view. This will just give me a little bit more of a pulse on what's going on after I sign things because I think too Brian Anderson's also kind of wanting to, you know, get a little bit better feel on some of the activity.

### Guest (2026-04-24T14:14:20.216Z)

That makes sense. So. And then so for that's noted. So if some, if you, if the contact owner has been changed manually, we want the sales rep to stay as the contact owner. So what I'm gonna do here, I'm gonna add another step to check if there is an owner. And to, if to check if there's an existing owner already. And if that happens, do you want we can, would you like to have like a task created for them directly for the new submission?

### You (2026-04-24T14:14:59.256Z)

If it doesn't have an owner and it's being assigned, you're asking if I want them to have a task created to follow up. Is that what you're asking?

### Guest (2026-04-24T14:15:08.776Z)

So we do have this for the new contact, but for the.

### You (2026-04-24T14:15:11.176Z)

Okay, that's what I thought.

### Guest (2026-04-24T14:15:13.656Z)

For the week inversions, since we're gonna skip the, we're gonna use like another branch. So we're gonna need like another. Yeah.

### You (2026-04-24T14:15:20.856Z)

Oh, so this is for the. Reconversion part. Okay. Yes, because that's what I manually do right now is when I get a reconversion come in. I make sure to check to see which is it new used rentals because that happens a lot. And then I manually create a task since it's already been assigned because a lot of times the assignment is typically. Already in place. But they won't know that because a haptus alert them somehow. And so I usually do a manual task. So I think. Putting in a task here would take that workload off. I'm trying to, I guess I could. One thing I'm just trying to be conscious about too is like, I know I'm trying to take the manual workload off of my shoulders, but I also. I don't want to lose sight of touching grass. So I don't know if there's anything that you suggest like if. Like a weekly report or something that I can like check in and be like look at the changes. I don't know. Something to think about for maybe like next week because I know you got a few things. But for even like a week after, I just want to make sure because that's one thing I'm worried about is the more things get automated. I tend to have trust issues. So I just don't want to like lose because that's one thing that I appreciate by doing all these manual things is I know it's happening. And I have trust that I know it's happening. And so I just kind of want some type of like sanity check. Just to make sure I'm not like getting way out of touch with what's going on and things could be like going crazy or whatever. That's just me being paranoid.

### Guest (2026-04-24T14:17:18.216Z)

Yes. Yeah. And you do have like two options. We can either like add the notification for you that says like this lead submitted the name of the form and it has been assigned to one of the sales reps here.

### You (2026-04-24T14:17:37.016Z)

Okay.

### Guest (2026-04-24T14:17:38.536Z)

Or both actually. You can also have like I can set up a report for you that you can check like on a weekly basis or whatever you'd like and you'll see all the form submissions, the contact owners, the tasks, and you can have like a view of everything.

### You (2026-04-24T14:17:55.736Z)

Let's just start with the first option and just kind of see. How that goes. And if I feel like it's still keeping me in touch without overwhelming me. Then we'll keep that. But if I feel like I'm still kind of missing a few things, then we can go the report route.

### Guest (2026-04-24T14:18:15.416Z)

That's not it. Awesome. Yeah. Thank you. So I have everything I need now to change to make the changes to the workflow. So add those steps and I'll let you know, I'll send you a message so you can review it before we turn it on.

### You (2026-04-24T14:18:33.336Z)

Awesome. And then the only other thing I've got for today would be just kind of talk through that finance shot form. Oh just a second. I gotta reply to this.

### Guest (2026-04-24T14:18:47.736Z)

Okay.

### You (2026-04-24T14:18:51.896Z)

Let me give them a call real quick. Do you mind? Okay.

### Guest (2026-04-24T14:18:55.256Z)

Of course.

### You (2026-04-24T14:19:01.736Z)

Come on. Hey, I just wanted to reply to you real quick. I'm on a call with Selma, but I've already addressed that to MJ and we're gonna have a quick little meeting after my meeting with Selma on how we wanna handle that. But we kind, I told him I'm a little conflicted on MTM or like MTM representative risk plying and more so we kind of should lean on like a partnership or like customer replying. But I haven't had a chance to talk to him yet. Because I have been in a meeting. So after I'm done with him, this I'm gonna go talk to him. Well, wait a minute. Oh, I missed that one comment. Okay, it's the same post. It was just there's been more comments being added that I haven't been updated on. So it's, I don't know yet, but it's, I've note, I saw it and I sent it to MJ and we're gonna discuss it here. After my meeting and I'll let you know. Okay, yeah, hold off for now. Yep, thanks. Bye. Okay, sorry, I'm back. We got just not so great comments that we want to try to find the best way to reply to. Okay. Back to, you were talking when I interrupted you.

### Guest (2026-04-24T14:20:41.336Z)

Now you're actually going to discuss the jot form. I finished what I had.

### You (2026-04-24T14:20:46.136Z)

Okay. So. We have that jot farm on our website. It's a credit app. And right now marketing doesn't do anything for it. When people come in and they submit it, it goes to our customer service department. But as we are kind of going through our customer service and in-house financing workflows. That was brought up as this should actually be like a lead tool because some people, yeah, they want to pre-qualify. But we're, I've got a few notes to ask MJ that if we do want to change that into a lead tool that we need to update some of the questioning. Because. There's a few questions that are missing like that they were talking about like, because some people will submit a pre-qualification form for financing without wanting to talk to a sales rep. They don't want to talk to sales at all. They just want to know are they approved and what they're approved for and then they might want to start the conversation with sales. Sometimes this comes in the exact opposite. And then sometimes it can come in during the middle of a process like of a sales pin working with a customer and then they submit that. So for one, I think. If we do that, we need to add a few extra questions on like at their, you know, pre-qualification only or do they already have a rep that they're working with. And then. We would turn it into a lead tool where then it would come through me first and then I would assign accordingly based on whatever they replied with. Like if they do have a sales rep, if they don't have a sales rep, if they want one, if they just want to go straight to financing. So I'm not really looking for any like action really too much on your point, but maybe thinking about it. And then we can kind of discuss more. My biggest thing was it's a jot form and she has to stay with jot form due to security and confidentiality reasons. Otherwise I would just be like can we change this into a gravity form since that's what we use on our website already. But she was pretty much. Saying that we need to stay with job form. If that changes, I'll let you know. But for one. You know, the integration to jot form to HubSpot and then like that workflow, I guess maybe, and maybe I'm overthinking it. Maybe it's just, hey, yeah, we just integrate it and then you're using it as a lead tool like you do for the others. I just kind of wanted some other opinions from you. Before we make any action because. We just had our. Overall this whole all the departments meeting about this, these workflows. So we're getting like the process like Jim is finishing the process mapping and like the hierarchy and then also like who's in charge of what and what steps. And so once I get that, I will be sharing that with you because then you and I are going to be brainstorming ways to kind of figure out how HubSpot can take off some of the manual work. But yeah, so that's kind of what my question was there. If you had anything or if there's any like. You know. Weird things that we need to keep in mind. I'm hoping that, I'm hoping since it's a form, it should be relatively simple. Just need the form. It might get the one thing that might get a little. All might need help with or talking through is, the mapping of properties if we do go through with integrating it because I just need to make sure it's not going to mess up any other properties that we have linked to any other forms. So any questions on that? I know I just spat a ton of crap. I.

### Guest (2026-04-24T14:25:03.736Z)

No, that's actually clear. I do. I understand like the requirements. So so far, yeah, I'll see if there's anything I can think of that we need to take into consideration when we do the integration.

### You (2026-04-24T14:25:10.136Z)

M okay.

### Guest (2026-04-24T14:25:19.976Z)

But yeah, I think no it is clear.

### You (2026-04-24T14:25:22.776Z)

Okay. And I'll be talking with him next week about that to for one, make sure that they do want me to kind of change that process, integrate it into HubSpot and make it go through me first before sending it to customer service finance or sales. So like, I think that it will eventually become something we will change. It just might not be immediately, it might be a few weeks down the road as because with all these changes between customer service, finance and sales. I'm really concerned about adaptability. And so I want to make sure when we roll out, I need all these changes. It's in a manner where people will actually follow and not just do it for a day. And then shove off to what they were doing before.

### Guest (2026-04-24T14:26:11.416Z)

That makes sense.

### You (2026-04-24T14:26:13.816Z)

Okay. Other than that, those are the two big things on my list. Things will get heavier once, like I said, I get that final process map for customer service and finance. And then I will be starting. The parts store shop of the parts Shopify store structuring. In May. So there might be a few things there that I will need to talk to you through. Once we, once we get up to that point. Did you have anything on your end?

### Guest (2026-04-24T14:26:51.816Z)

No, I mainly had the lead assignment. So I have now to make the changes.

### You (2026-04-24T14:26:54.136Z)

Okay. Okay, awesome. Yeah, and then I just want to check in. Are you still, I know we can like, you know, work has been up and down. But I just wanted to make sure that you're still good. You're still happy with our partnership. I don't want to, I don't want to also be a waste of time. I do appreciate you even on the weeks where I don't have much for you. But I also want to make sure that you're okay with that too. I know you also have other projects and clients.

### Guest (2026-04-24T14:27:27.096Z)

Yeah, of course. I enjoy. I enjoy working with you as well. Like I don't have any issues with needing to do like specific hours really. I don't. Like I don't have like a minimum or something as long as we, you know, it could be like we could pause for an entire month, then work like it picks up on another month that's totally fine with me. I don't have any issues.

### You (2026-04-24T14:27:38.936Z)

Okay. Okay. I just wanted to make sure some people don't like that. I wanted to be respectful of your wishes too.

### Guest (2026-04-24T14:27:50.136Z)

With. No, you're good. Thank you for checking.

### You (2026-04-24T14:27:58.936Z)

Okay. Great. No problem. Other than that, I think we could probably end a little early and that way I can help figure out how to.

### Guest (2026-04-24T14:28:09.896Z)

The comments.

### You (2026-04-24T14:28:10.936Z)

Deal with these comments. So yeah, you have a great rest of your day. As of now, we'll plan on next Friday unless something comes up.

### Guest (2026-04-24T14:28:22.456Z)

Awesome. That sounds good.

### You (2026-04-24T14:28:23.736Z)

And then just ping me in the chat if you have any updates or questions and I'll do the same.

### Guest (2026-04-24T14:28:28.616Z)

I will. Awesome. Thank you.

### You (2026-04-24T14:28:29.576Z)

Perfect. Thank you so much.

### Guest (2026-04-24T14:28:31.096Z)

Allie. Thank you.

### You (2026-04-24T14:28:32.536Z)

You too. Bye.

