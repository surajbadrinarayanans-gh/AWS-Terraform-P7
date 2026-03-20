# 3 Tier Archicture using Terraform:

---

#### Project Introduction:

In this project I designed and implemented a production-grade 3-tier AWS architecture using Terraform with a focus on immutable infrastructure and automation.

I leveraged Launch Templates and Auto Scaling Groups to provision private application instances from a custom AMI, ensuring scalability and self-healing capabilities. 

Additionally, I used Terraform’s template to inject user data scripts that automatically configure instances at launch, eliminating manual setup and ensuring consistency.

#### Project Architecture and Folder Structure:

![1773989916199](image/README/1773989916199.png)


![1773984605681](image/README/1773984605681.png)

![1773984676116](image/README/1773984676116.png)

---

#### Step 1 - Remote Backend Setup:

![1773974268420](image/README/1773974268420.png)

Creating a Bucket and enabling versioning. 

Versioning is enabled for an extra functionality to the statefile so that we can rollback to previous versions if needed.

![1773974333916](image/README/1773974333916.png)

The bucket is successfully created.

![1773974388656](image/README/1773974388656.png)

Creating the DynamoDB for state locking so that cuncurrent users cannot access the state files simultaneously.

This ensures the consistent and error free state file for futher uses.

![1773974478088](image/README/1773974478088.png)

Configuring the backend for remote storage of the state file.

![1773974511953](image/README/1773974511953.png)

Configuring provider.tf so that terraform can connect to the provider and perform necessary API calls.

![1773974585797](image/README/1773974585797.png)

The remote state backend is successfully initialised and can be used for storage of the state file securely.

![1773974887674](image/README/1773974887674.png)

![1773977978027](image/README/1773977978027.png)

---

#### Step 2 - VPC Creation:

![1773975316356](image/README/1773975316356.png)

The VPC module is referenced in the root mainl.tf file.

The following have been mentioned in sequence in the /module/vpc/main.tf file:

- VPC Creation.
- IGW Creation (which takes the output of VPC ID).
- Public subnet creation using count.index for creating in 2 AZ.
- Private subnet creation using count.index for creating in 2 AZ.
- Route table creation for public subnet.
- EIP allocation and NAT gateway creation.
- Route table creation for private subnet.

![1773975647192](image/README/1773975647192.png)

![1773975740791](image/README/1773975740791.png)

![1773975674718](image/README/1773975674718.png)

![1773975767553](image/README/1773975767553.png)

---

#### Step 3 - Bastion Host Creation:

![1773977128809](image/README/1773977128809.png)

![1773976181748](image/README/1773976181748.png)

![1773977101601](image/README/1773977101601.png)

![1773977536036](image/README/1773977536036.png)

---

#### Step 4 - ALB Creation:

![1773977518703](image/README/1773977518703.png)

The following are created in /modules/alb/main.tf:

- Creating security group for the ALB.
- Creating the ALB.
- Creating the target group for ALB to send traffic to.
- Creating the listener that actually routes the traffic.

![1773978002018](image/README/1773978002018.png)

![1773978037505](image/README/1773978037505.png)

---

#### Step 5 - APP TIER (Launch Template + ASG + User Data):

![1773978362715](image/README/1773978362715.png)

Creating app.sh.tpl for the instance launch template under user-data folder in the root directory.

![1773978704633](image/README/1773978704633.png)

The following are created under app-tier module:

- Security group for the app instance.
- Launch template that uses the user data script.
- Target group connection where the ASG fills the target group bucket of the ALB.

![1773979661118](image/README/1773979661118.png)

![1773980043536](image/README/1773980043536.png)

---

#### Step 6 - Deletion of Resources:

![1773984551258](image/README/1773984551258.png)
