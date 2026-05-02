resource "aws_security_group" "main" {
  name = var.sg_name
  description = var.sg_description
  vpc_id = var.vpc_id
  egress {
    from_port        =  0        #var.egress_from_port
    to_port          =  0        #var.egress_to_port
    protocol         = "-1"      #var.protocol
    cidr_blocks      =  ["0.0.0.0/0"]            #var.cidr # internet
   
  }

  tags = merge(
    var.sg_tags,
    local.common_tags,
    {
      Name = "${local.common_name_suffix}-${var.sg_name}"
    },  
  )
}