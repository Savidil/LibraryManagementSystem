<?php if(!isset($Translation)){ @header('Location:index.php'); exit; } ?>
<?php include_once("{$currDir}/header.php"); ?>
<?php @include("{$currDir}/hooks/links-home.php"); ?>
<!DOCTYPE html>
<html>
<head>
	<title>Dashboard</title>
   <link id="browser_favicon" rel="shortcut icon" href="<?php echo PREPEND_PATH; ?>resources/images/appgini-icon.png">

    <link rel="stylesheet" href="<?php echo PREPEND_PATH; ?>resources/initializr/css/bootstrap.css">
    <!--[if gt IE 8]><!-->
      <link rel="stylesheet" href="<?php echo PREPEND_PATH; ?>resources/initializr/css/bootstrap-theme.css">
    <!--<![endif]-->
    <link rel="stylesheet" href="<?php echo PREPEND_PATH; ?>resources/lightbox/css/lightbox.css" media="screen">
    <link rel="stylesheet" href="<?php echo PREPEND_PATH; ?>resources/select2/select2.css" media="screen">
    <link rel="stylesheet" href="<?php echo PREPEND_PATH; ?>resources/timepicker/bootstrap-timepicker.min.css" media="screen">
    <link rel="stylesheet" href="<?php echo PREPEND_PATH; ?>resources/datepicker/css/datepicker.css" media="screen">
    <link rel="stylesheet" href="<?php echo PREPEND_PATH; ?>dynamic.css.php">

    <!--[if lt IE 9]>
      <script src="<?php echo PREPEND_PATH; ?>resources/initializr/js/vendor/modernizr-2.6.2-respond-1.1.0.min.js"></script>
    <![endif]-->
    <script src="<?php echo PREPEND_PATH; ?>resources/jquery/js/jquery-1.12.4.min.js"></script>
    <script>var $j = jQuery.noConflict();</script>
    <script src="<?php echo PREPEND_PATH; ?>resources/jquery/js/jquery.mark.min.js"></script>
    <script src="<?php echo PREPEND_PATH; ?>resources/initializr/js/vendor/bootstrap.min.js"></script>
    <script src="<?php echo PREPEND_PATH; ?>resources/lightbox/js/prototype.js"></script>
    <script src="<?php echo PREPEND_PATH; ?>resources/lightbox/js/scriptaculous.js?load=effects"></script>
    <script src="<?php echo PREPEND_PATH; ?>resources/select2/select2.min.js"></script>
    <script src="<?php echo PREPEND_PATH; ?>resources/timepicker/bootstrap-timepicker.min.js"></script>
    <script src="<?php echo PREPEND_PATH; ?>resources/jscookie/js.cookie.js"></script>
    <script src="<?php echo PREPEND_PATH; ?>resources/datepicker/js/datepicker.packed.js"></script>
    <script src="<?php echo PREPEND_PATH; ?>common.js.php"></script>
    <?php if(isset($x->TableName) && is_file(dirname(__FILE__) . "/hooks/{$x->TableName}-tv.js")){ ?>
      <script src="<?php echo PREPEND_PATH; ?>hooks/<?php echo $x->TableName; ?>-tv.js"></script>
    <?php } ?>
</head>
<!--widgets here-->
<!-- Welcome header -->
<div class="row">
    <div class="col-lg-12">
        <div class="text-center" style="margin-bottom: 30px;">
            <h1 style="color: #1c5c81ff; font-weight: bold;">Welcome to Library Management System...!</h1>
        </div>
    </div>
</div>

<div class="row">
        <div class="col-lg-5 col-xs-10">
          <!-- small box -->
          <div class="small-box bg-green">
            <div class="inner">
              <h3><?php include_once('members_count.php');?></h3>

              <p>Registered Members</p>
            </div>
            <div class="icon">
              <i class="fa fa-user-plus"></i>
            </div>
            <a href="Users_view.php" class="small-box-footer">View More <i class="fa fa-eye"></i></a>
          </div>
        </div>
        <!-- ./col -->
        <div class="col-lg-5 col-xs-10">
          <!-- small box -->
          <div class="small-box bg-aqua" >
            <div class="inner">
              <h3><?php include_once('books_count.php');?></h3>

              <p>Total Books</p>
            </div>
            <div class="icon">
              <i class="fa fa-book"></i>
            </div>
            <a href="books_view.php" class="small-box-footer">View More <i class="fa fa-eye"></i></a>
          </div>
        </div>
        <!-- ./col -->
        
        
        <!-- ./col -->
        
        <!-- ./col -->
      </div><!--/first set-->
      <!--second set-->
      <div class="row">
        <div class="col-lg-5 col-xs-10">
          <!-- small box -->
          <div class="small-box bg-yellow">
            <div class="inner">
              <h3><?php include_once('issue_count.php');?></h3>

              <p>Total Issued Books</p>
            </div>
            <div class="icon">
              <i class="fa  fa-check"></i>
            </div>
                <a href="Book_Issue_view.php" class="small-box-footer">View More <i class="fa fa-eye"></i></a>
          </div>
        </div>

        <!-- /.col -->
        <div class="col-lg-5 col-xs-10">
          <!-- small box -->
          <div class="small-box bg-red">
            <div class="inner">
              <h3><?php include_once('returned_count.php');?></h3>

              <p>Total Returned Books</p>
            </div>
            <div class="icon">
              <i class="fa  fa-reply"></i>
            </div>
                <a href="Return_Book_view.php" class="small-box-footer">View More <i class="fa fa-eye"></i></a>
          </div>
        </div>

        <!-- /.col -->

        

        <!-- /.col -->

        <!-- fix for small devices only -->
        <div class="clearfix visible-sm-block"></div>

        <!-- /.col -->
        
        <!-- /.col -->
      </div><!--/second set-->
      <!--widgets end here-->
      <?php include_once('home.php'); ?>
	</div>
</div>
</body>
</html>