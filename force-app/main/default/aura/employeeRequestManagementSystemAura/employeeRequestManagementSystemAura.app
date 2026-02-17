<aura:application
  extends="ltng:outApp"
  access="GLOBAL"
  implements="ltng:allowGuestAccess"
>
  <aura:dependency resource="c:employeeRequestManagementSystem" />
  <div class="slds-p-around_medium">
    <c:employeeRequestManagementSystem />
  </div>
</aura:application>
