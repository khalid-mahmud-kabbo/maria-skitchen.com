<div class="row">
        <div class="col-sm-12 col-md-12">
            <div class="panel">
               
                <div class="panel-body">
                    <fieldset class="border p-2">
                       <legend  class="w-auto"><?php echo $title; ?></legend>
                    </fieldset>
					<div class="row">
                             <div class="col-sm-12" id="findfood">
                                <table class="table datatable table-fixed table-bordered table-hover bg-white" id="purchaseTable">
                                <thead>
                                     <tr>
                                            <th class="text-center"><?php echo display('sl')?> </th>
                                            <th class="text-center"><?php echo display('orderid')?> </th>
                                            <th class="text-center"><?php echo display('customer_name');?></th>
                                            <th class="text-center"><?php echo display('customer_type');?></th> 
                                            <th class="text-center"><?php echo display('waiter');?></th> 
                                            <th class="text-center"><?php echo display('table');?></th>
                                            <th class="text-center"><?php echo display('ordate');?></th>
                                            <th class="text-right"><?php echo display('amount');?></th>
                                            <th class="text-right"><?php echo display('status');?></th>
                                            <th class="text-center"><?php echo display('action');?></th> 
                                        </tr>
                                </thead>
                                <tbody>
                                <?php $i=0;
								foreach($iteminfo as $item){
									$i++;
									?>
                                	<tr>
                                    	<td class="text-center"><?php echo $pagenum+$i;?></td>
                                        <td class="text-center"><?php echo $item->order_id;?></td>
                                        <td class="text-center"><?php echo $item->customer_name;?></td>
                                        <td class="text-center"><?php echo $item->customer_type;?></td>
                                        <td class="text-center"><?php echo $item->first_name.' '.$item->last_name;?></td>
                                        <td class="text-center"><?php echo $item->tablename;?></td>
                                         <td class="text-center"><?php $originalDate = $item->order_date;
											echo $newDate = date("d-M-Y", strtotime($originalDate));?></td>
                                        <td class="text-right"><?php if($currency->position==1){echo $currency->curr_icon;}?> <?php echo $item->totalamount;?> <?php if($currency->position==2){echo $currency->curr_icon;}?> </td>
                                        <td class="text-right"><?php $statuses = [1 => 'Pending',2 => 'Processing',3 => 'Ready',4 => 'Served',5 => 'Cancel',];echo $statuses[$item->order_status] ?? 'Unknown';?></td>
                                    	
                                        
                                        
                                        
                                       <td class="text-left">
    <?php if ($this->permission->method('ordermanage', 'update')->access()): ?>

        <!-- Accept / Cancel button -->
        <a href="javascript:;"
           id="accepticon_<?php echo $item->order_id; ?>"
           data-id="<?php echo $item->order_id; ?>"
           data-type="<?php echo $item->order_status; ?>"
           class="btn btn-danger btn-sm mr-1 aceptorcancel"
           data-toggle="tooltip"
           data-placement="left"
           title="Accept or Cancel">
            <i class="fa fa-info-circle"></i>
        </a>

        <!-- Merge / Make Payment button -->
        <?php if ($item->bill_status == 0 && $item->orderacceptreject != 0): ?>
            <a href="javascript:;"
               onclick="createMargeorder(<?php echo $item->order_id; ?>, 1)"
               id="hidecombtn_<?php echo $item->order_id; ?>"
               class="btn btn-success btn-sm mr-1"
               data-toggle="tooltip"
               data-placement="left"
               title="Make Payment">
                <i class="fa fa-window-restore" aria-hidden="true"></i>
            </a>
        <?php endif; ?>

        <!-- Edit -->
        <a href="<?php echo base_url("ordermanage/order/otherupdateorder/$item->order_id"); ?>"
           class="btn btn-danger btn-sm"
           data-toggle="tooltip"
           data-placement="left"
           title="Edit">
            <i class="fa fa-pencil" aria-hidden="true"></i>
        </a>

        <!-- Details -->
        <a href="<?php echo base_url("ordermanage/order/orderdetails/$item->order_id"); ?>"
           class="btn btn-info btn-sm"
           data-toggle="tooltip"
           data-placement="left"
           title="Details">
            <i class="fa fa-eye" aria-hidden="true"></i>
        </a>

    <?php endif; ?>

    <!-- Invoice (always visible) -->
    <a href="<?php echo base_url("ordermanage/order/posorderinvoice/$item->order_id"); ?>"
       class="btn btn-success btn-sm"
       data-toggle="tooltip"
       data-placement="left"
       title="Invoice">
        <i class="fa fa-window-maximize" aria-hidden="true"></i>
    </a>
</td>




                                    </tr>
                                <?php } ?>
                                </tbody>
                                <tfoot>
                                    
                                </tfoot>
                            </table>
                            <div class="text-right"></div>
                            </div>
                        </div>


                         <div id="payprint_marge" class="modal fade  bd-example-modal-lg" role="dialog">
    <div class="modal-dialog modal-lg" id="modal-ajaxview">
 
        </div>

    </div>


                </div> 
            </div>
        </div>
    </div>

    <div id="payprint_split" class="modal fade  bd-example-modal-lg" role="dialog">
  <div class="modal-dialog modal-lg" id="modal-ajaxview-split"> </div>
</div>
<script src="<?php echo base_url('application/modules/ordermanage/assets/js/orderlist.js'); ?>" type="text/javascript"></script>
