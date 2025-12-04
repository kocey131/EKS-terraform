module "core_compute" {
  source = "./modules/core-compute"
  vpc_cidr = var.vpc_cidr
  project_name = var.project_name
  region = var.region
  public-01-subnet = var.public-01-subnet
  public-02-subnet = var.public-02-subnet
  public-03-subnet = var.public-03-subnet
  private-01-subnet = var.private-01-subnet
  private-02-subnet = var.private-02-subnet
  private-03-subnet = var.private-03-subnet

}

